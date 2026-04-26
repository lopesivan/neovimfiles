#include <gtkmm.h>
#include <iostream>
#include <cstdio>

// Janela principal da aplicação
class MainWindow : public Gtk::Window {
public:
    MainWindow() {
        // Configurações da janela
        set_title("Aplicação GTKmm - Exemplo Completo");
        set_default_size(600, 400);
        
        // Box principal vertical
        m_box_main.set_orientation(Gtk::Orientation::VERTICAL);
        m_box_main.set_spacing(10);
        m_box_main.set_margin(10);
        set_child(m_box_main);
        
        // === BARRA DE MENU ===
        setupMenu();
        
        // === NOTEBOOK (ABAS) ===
        m_notebook.set_vexpand(true);
        m_box_main.append(m_notebook);
        
        // Aba 1: Widgets básicos
        setupTab1();
        
        // Aba 2: Entrada de texto
        setupTab2();
        
        // Aba 3: Lista e TreeView
        setupTab3();
        
        // === BARRA DE STATUS ===
        m_statusbar.set_margin(5);
        m_statusbar.push("Aplicação GTKmm iniciada!");
        m_box_main.append(m_statusbar);
    }

protected:
    // Containers principais
    Gtk::Box m_box_main;
    Gtk::Notebook m_notebook;
    Gtk::Statusbar m_statusbar;
    
    // === ABA 1: Widgets Básicos ===
    Gtk::Box m_box_tab1;
    Gtk::Label m_label_hello;
    Gtk::Button m_button_click;
    Gtk::Button m_button_color;
    Gtk::CheckButton m_check1, m_check2;
    Gtk::Scale m_scale;
    Gtk::ProgressBar m_progress;
    Gtk::SpinButton m_spin;
    
    // === ABA 2: Entrada de Texto ===
    Gtk::Box m_box_tab2;
    Gtk::Label m_label_name;
    Gtk::Entry m_entry_name;
    Gtk::TextView m_textview;
    Gtk::ScrolledWindow m_scrolled;
    Gtk::Button m_button_submit;
    
    // === ABA 3: Lista ===
    Gtk::Box m_box_tab3;
    Gtk::ScrolledWindow m_scrolled_list;
    Gtk::ListBox m_listbox;
    Gtk::Entry m_entry_item;
    Gtk::Button m_button_add;
    
    void setupMenu() {
        auto menu_bar = Gtk::make_managed<Gtk::Box>(Gtk::Orientation::HORIZONTAL);
        menu_bar->set_spacing(5);
        
        auto btn_arquivo = Gtk::make_managed<Gtk::Button>("Arquivo");
        auto btn_editar = Gtk::make_managed<Gtk::Button>("Editar");
        auto btn_ajuda = Gtk::make_managed<Gtk::Button>("Ajuda");
        
        btn_arquivo->signal_clicked().connect(
            sigc::mem_fun(*this, &MainWindow::on_menu_arquivo));
        btn_ajuda->signal_clicked().connect(
            sigc::mem_fun(*this, &MainWindow::on_menu_ajuda));
        
        menu_bar->append(*btn_arquivo);
        menu_bar->append(*btn_editar);
        menu_bar->append(*btn_ajuda);
        
        m_box_main.append(*menu_bar);
    }
    
    void setupTab1() {
        m_box_tab1.set_orientation(Gtk::Orientation::VERTICAL);
        m_box_tab1.set_spacing(10);
        m_box_tab1.set_margin(15);
        
        // Label
        m_label_hello.set_markup("<big><b>Bem-vindo ao GTKmm!</b></big>");
        m_box_tab1.append(m_label_hello);
        
        // Botão com contador
        m_button_click.set_label("Clique aqui (0 vezes)");
        m_button_click.signal_clicked().connect(
            sigc::mem_fun(*this, &MainWindow::on_button_clicked));
        m_box_tab1.append(m_button_click);
        
        // Botão para escolher cor
        m_button_color.set_label("Escolher Cor");
        m_button_color.signal_clicked().connect(
            sigc::mem_fun(*this, &MainWindow::on_button_color));
        m_box_tab1.append(m_button_color);
        
        // CheckButtons
        m_check1.set_label("Opção 1");
        m_check2.set_label("Opção 2");
        m_check1.signal_toggled().connect(
            sigc::mem_fun(*this, &MainWindow::on_check_toggled));
        m_box_tab1.append(m_check1);
        m_box_tab1.append(m_check2);
        
        // Scale (controle deslizante)
        m_scale.set_range(0, 100);
        m_scale.set_value(50);
        m_scale.set_draw_value(true);
        m_scale.signal_value_changed().connect(
            sigc::mem_fun(*this, &MainWindow::on_scale_changed));
        m_box_tab1.append(m_scale);
        
        // ProgressBar
        m_progress.set_fraction(0.5);
        m_progress.set_show_text(true);
        m_box_tab1.append(m_progress);
        
        // SpinButton
        auto adj = Gtk::Adjustment::create(10.0, 0.0, 100.0, 1.0, 5.0, 0.0);
        m_spin.set_adjustment(adj);
        m_box_tab1.append(m_spin);
        
        m_notebook.append_page(m_box_tab1, "Widgets Básicos");
    }
    
    void setupTab2() {
        m_box_tab2.set_orientation(Gtk::Orientation::VERTICAL);
        m_box_tab2.set_spacing(10);
        m_box_tab2.set_margin(15);
        
        // Entrada de nome
        m_label_name.set_text("Digite seu nome:");
        m_box_tab2.append(m_label_name);
        
        m_entry_name.set_placeholder_text("Seu nome aqui...");
        m_box_tab2.append(m_entry_name);
        
        // TextView com scroll
        m_scrolled.set_child(m_textview);
        m_scrolled.set_policy(Gtk::PolicyType::AUTOMATIC, 
                             Gtk::PolicyType::AUTOMATIC);
        m_scrolled.set_vexpand(true);
        
        auto buffer = m_textview.get_buffer();
        buffer->set_text("Digite algo aqui...\nVárias linhas são permitidas!");
        
        m_box_tab2.append(m_scrolled);
        
        // Botão submit
        m_button_submit.set_label("Enviar");
        m_button_submit.signal_clicked().connect(
            sigc::mem_fun(*this, &MainWindow::on_button_submit));
        m_box_tab2.append(m_button_submit);
        
        m_notebook.append_page(m_box_tab2, "Entrada de Texto");
    }
    
    void setupTab3() {
        m_box_tab3.set_orientation(Gtk::Orientation::VERTICAL);
        m_box_tab3.set_spacing(10);
        m_box_tab3.set_margin(15);
        
        // Campo para adicionar itens
        auto box_add = Gtk::make_managed<Gtk::Box>(Gtk::Orientation::HORIZONTAL);
        box_add->set_spacing(5);
        
        m_entry_item.set_placeholder_text("Novo item...");
        m_entry_item.set_hexpand(true);
        box_add->append(m_entry_item);
        
        m_button_add.set_label("Adicionar");
        m_button_add.signal_clicked().connect(
            sigc::mem_fun(*this, &MainWindow::on_button_add_item));
        box_add->append(m_button_add);
        
        m_box_tab3.append(*box_add);
        
        // Lista com scroll
        m_scrolled_list.set_child(m_listbox);
        m_scrolled_list.set_policy(Gtk::PolicyType::AUTOMATIC,
                                   Gtk::PolicyType::AUTOMATIC);
        m_scrolled_list.set_vexpand(true);
        
        // Adiciona itens iniciais
        addListItem("Item 1");
        addListItem("Item 2");
        addListItem("Item 3");
        
        m_box_tab3.append(m_scrolled_list);
        
        m_notebook.append_page(m_box_tab3, "Lista");
    }
    
    // === CALLBACKS ===
    
    void on_button_clicked() {
        static int count = 0;
        count++;
        m_button_click.set_label("Clique aqui (" + 
                                 std::to_string(count) + " vezes)");
        m_statusbar.push("Botão clicado " + std::to_string(count) + " vezes");
    }
    
    void on_button_color() {
        auto dialog = Gtk::ColorDialog::create();
        
        // Cor inicial (branco)
        Gdk::RGBA initial_color;
        initial_color.set_rgba(1.0, 1.0, 1.0, 1.0);
        
        dialog->choose_rgba(*this, initial_color,
            sigc::bind(sigc::mem_fun(*this, &MainWindow::on_color_chosen), dialog));
    }
    
    void on_color_chosen(Glib::RefPtr<Gio::AsyncResult>& result, 
                        Glib::RefPtr<Gtk::ColorDialog> dialog) {
        try {
            auto color = dialog->choose_rgba_finish(result);
            char buffer[100];
            snprintf(buffer, sizeof(buffer), 
                    "Cor: R=%.2f G=%.2f B=%.2f", 
                    color.get_red(), color.get_green(), color.get_blue());
            m_statusbar.push(buffer);
        } catch (const Glib::Error& err) {
            // Usuário cancelou
        } catch (...) {
            m_statusbar.push("Erro ao selecionar cor");
        }
    }
    
    void on_check_toggled() {
        std::string msg = "Check 1: ";
        msg += m_check1.get_active() ? "ON" : "OFF";
        msg += " | Check 2: ";
        msg += m_check2.get_active() ? "ON" : "OFF";
        m_statusbar.push(msg);
    }
    
    void on_scale_changed() {
        double value = m_scale.get_value();
        m_progress.set_fraction(value / 100.0);
        m_progress.set_text(std::to_string((int)value) + "%");
        m_statusbar.push("Scale: " + std::to_string((int)value));
    }
    
    void on_button_submit() {
        std::string name = m_entry_name.get_text();
        auto buffer = m_textview.get_buffer();
        std::string text = buffer->get_text();
        
        auto dialog = Gtk::AlertDialog::create("Dados Recebidos");
        dialog->set_detail("Nome: " + name + "\n\nTexto:\n" + text);
        dialog->show(*this);
        
        m_statusbar.push("Formulário enviado!");
    }
    
    void on_button_add_item() {
        std::string item = m_entry_item.get_text();
        if (!item.empty()) {
            addListItem(item);
            m_entry_item.set_text("");
            m_statusbar.push("Item adicionado: " + item);
        }
    }
    
    void addListItem(const std::string& text) {
        auto label = Gtk::make_managed<Gtk::Label>(text);
        label->set_margin(5);
        m_listbox.append(*label);
    }
    
    void on_menu_arquivo() {
        auto dialog = Gtk::AlertDialog::create("Menu Arquivo");
        dialog->set_detail("Opções de arquivo aqui!");
        dialog->show(*this);
    }
    
    void on_menu_ajuda() {
        auto dialog = Gtk::AlertDialog::create("Sobre");
        dialog->set_detail("Exemplo GTKmm 4.0\nCriado com C++");
        dialog->show(*this);
    }
};

int main(int argc, char* argv[]) {
    auto app = Gtk::Application::create("com.exemplo.gtkmm");
    
    return app->make_window_and_run<MainWindow>(argc, argv);
}
