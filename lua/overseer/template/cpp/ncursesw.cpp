#include <ncurses.h>
#include <string>
#include <vector>
#include <ctime>

class SimpleApp
{
private:
    WINDOW* mainWin;
    WINDOW* menuWin;
    WINDOW* contentWin;
    WINDOW* statusWin;
    int height, width;
    int currentMenu;
    std::vector<std::string> menuItems;

public:
    SimpleApp() : currentMenu (0)
    {
        // Inicializa ncurses
        initscr();
        cbreak();
        noecho();
        keypad (stdscr, TRUE);
        curs_set (0);

        // Inicializa cores
        if (has_colors())
        {
            start_color();
            init_pair (1, COLOR_WHITE, COLOR_BLUE);  // Menu
            init_pair (2, COLOR_BLACK, COLOR_CYAN);  // Menu selecionado
            init_pair (3, COLOR_YELLOW, COLOR_BLACK); // Conteúdo
            init_pair (4, COLOR_WHITE, COLOR_RED);   // Status
        }

        getmaxyx (stdscr, height, width);

        // Itens do menu
        menuItems = {"Informações", "Desenhar Formas", "Entrada de Texto", "Animação", "Sair"};

        createWindows();
    }

    ~SimpleApp()
    {
        delwin (menuWin);
        delwin (contentWin);
        delwin (statusWin);
        endwin();
    }

    void createWindows()
    {
        // Janela de menu (lateral esquerda)
        menuWin = newwin (height - 3, 20, 0, 0);
        wbkgd (menuWin, COLOR_PAIR (1));

        // Janela de conteúdo (direita)
        contentWin = newwin (height - 3, width - 20, 0, 20);
        wbkgd (contentWin, COLOR_PAIR (3));

        // Janela de status (inferior)
        statusWin = newwin (3, width, height - 3, 0);
        wbkgd (statusWin, COLOR_PAIR (4));
    }

    void drawMenu()
    {
        werase (menuWin);
        box (menuWin, 0, 0);
        mvwprintw (menuWin, 0, 2, "[ MENU ]");

        for (size_t i = 0; i < menuItems.size(); i++)
        {
            if (i == currentMenu)
            {
                wattron (menuWin, COLOR_PAIR (2) | A_BOLD);
                mvwprintw (menuWin, i + 2, 2, "> %s", menuItems[i].c_str());
                wattroff (menuWin, COLOR_PAIR (2) | A_BOLD);
            }
            else
            {
                mvwprintw (menuWin, i + 2, 2, "  %s", menuItems[i].c_str());
            }
        }

        wrefresh (menuWin);
    }

    void drawStatus (const std::string& msg)
    {
        werase (statusWin);
        box (statusWin, 0, 0);
        mvwprintw (statusWin, 1, 2, "Status: %s", msg.c_str());
        mvwprintw (statusWin, 1, width - 30, "Use ↑↓ para navegar, ENTER para selecionar");
        wrefresh (statusWin);
    }

    void showInfo()
    {
        werase (contentWin);
        box (contentWin, 0, 0);
        mvwprintw (contentWin, 1, 2, "=== INFORMAÇÕES DO SISTEMA ===");
        mvwprintw (contentWin, 3, 2, "Dimensões da tela: %d x %d", width, height);
        mvwprintw (contentWin, 4, 2, "Suporte a cores: %s", has_colors() ? "Sim" : "Não");
        mvwprintw (contentWin, 5, 2, "Número de cores: %d", COLORS);
        mvwprintw (contentWin, 6, 2, "Pares de cores: %d", COLOR_PAIRS);

        time_t now = time (0);
        mvwprintw (contentWin, 8, 2, "Data/Hora: %s", ctime (&now));

        wrefresh (contentWin);
        drawStatus ("Mostrando informações do sistema");
    }

    void drawShapes()
    {
        werase (contentWin);
        box (contentWin, 0, 0);
        mvwprintw (contentWin, 1, 2, "=== DESENHANDO FORMAS ===");

        // Desenha um retângulo
        for (int i = 5; i < 10; i++)
        {
            mvwhline (contentWin, i, 5, '#', 15);
        }
        mvwprintw (contentWin, 11, 5, "Retângulo");

        // Desenha um triângulo
        for (int i = 0; i < 5; i++)
        {
            mvwhline (contentWin, 5 + i, 25 - i, '*', 2 * i + 1);
        }
        mvwprintw (contentWin, 11, 23, "Triângulo");

        // Desenha um losango
        int centerX = 45, centerY = 7;
        for (int i = 0; i <= 2; i++)
        {
            mvwaddch (contentWin, centerY - i, centerX - 2 + i, '+');
            mvwaddch (contentWin, centerY - i, centerX + 2 - i, '+');
            mvwaddch (contentWin, centerY + i, centerX - 2 + i, '+');
            mvwaddch (contentWin, centerY + i, centerX + 2 - i, '+');
        }
        mvwprintw (contentWin, 11, 42, "Losango");

        wrefresh (contentWin);
        drawStatus ("Formas geométricas desenhadas");
    }

    void textInput()
    {
        werase (contentWin);
        box (contentWin, 0, 0);
        mvwprintw (contentWin, 1, 2, "=== ENTRADA DE TEXTO ===");
        mvwprintw (contentWin, 3, 2, "Digite seu nome (pressione ENTER quando terminar):");
        mvwprintw (contentWin, 5, 2, "Nome: ");

        wrefresh (contentWin);

        echo();
        curs_set (1);

        char name[50];
        mvwgetnstr (contentWin, 5, 8, name, 49);

        noecho();
        curs_set (0);

        mvwprintw (contentWin, 7, 2, "Olá, %s! Bem-vindo(a) ao exemplo NCurses++!", name);
        mvwprintw (contentWin, 9, 2, "Pressione qualquer tecla para continuar...");

        wrefresh (contentWin);
        wgetch (contentWin);

        drawStatus ("Entrada de texto concluída");
    }

    void animation()
    {
        werase (contentWin);
        box (contentWin, 0, 0);
        mvwprintw (contentWin, 1, 2, "=== ANIMAÇÃO SIMPLES ===");
        mvwprintw (contentWin, 3, 2, "Observe a bola se movendo...");
        mvwprintw (contentWin, height - 6, 2, "Pressione qualquer tecla para parar");

        int x = 5, y = 6;
        int dx = 1, dy = 1;
        int maxX = width - 22, maxY = height - 8;

        timeout (50);

        while (wgetch (contentWin) == ERR)
        {
            // Apaga posição anterior
            mvwaddch (contentWin, y, x, ' ');

            // Atualiza posição
            x += dx;
            y += dy;

            // Verifica colisões com bordas
            if (x <= 2 || x >= maxX) dx = -dx;
            if (y <= 4 || y >= maxY) dy = -dy;

            // Desenha na nova posição
            mvwaddch (contentWin, y, x, 'O' | A_BOLD);

            wrefresh (contentWin);
        }

        timeout (-1);
        drawStatus ("Animação interrompida");
    }

    void run()
    {
        int ch;
        bool running = true;

        while (running)
        {
            drawMenu();

            switch (currentMenu)
            {
            case 0:
                showInfo();
                break;
            case 1:
                drawShapes();
                break;
            case 2:
                textInput();
                break;
            case 3:
                animation();
                break;
            }

            ch = getch();

            switch (ch)
            {
            case KEY_UP:
                if (currentMenu > 0) currentMenu--;
                break;
            case KEY_DOWN:
                if (currentMenu < (int)menuItems.size() - 1) currentMenu++;
                break;
            case 10: // ENTER
            case KEY_ENTER:
                if (currentMenu == 4) running = false;
                break;
            case 'q':
            case 'Q':
                running = false;
                break;
            }
        }
    }
};

int main()
{
    SimpleApp app;
    app.run();
    return 0;
}
