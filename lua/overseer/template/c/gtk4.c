#include <gtk/gtk.h>
#include <stdio.h>

// Variável global (ou da estrutura) para o label de status
GtkWidget *status_label;

// --- Callback para o Botão 1 ---
static void on_button1_clicked(GtkWidget *widget, gpointer data) {
    g_print("Botão 1 Clicado! \n");
    // Atualiza o texto do label de status
    gtk_label_set_text(GTK_LABEL(status_label), "Status: Botão 1 foi pressionado. Olá, Mundo!");
}

// --- Callback para o Botão 2 ---
static void on_button2_clicked(GtkWidget *widget, gpointer data) {
    g_print("Botão 2 Clicado! \n");
    // Atualiza o texto do label de status
    gtk_label_set_text(GTK_LABEL(status_label), "Status: Botão 2 foi pressionado. GTK 4 Funciona!");
}

// --- Função de Ativação da Aplicação ---
static void activate(GtkApplication *app, gpointer user_data) {
    GtkWidget *window;
    GtkWidget *box;
    GtkWidget *label_header;
    GtkWidget *button1;
    GtkWidget *button2;

    // 1. Criar a Janela (GtkWindow)
    window = gtk_application_window_new(app);
    gtk_window_set_title(GTK_WINDOW(window), "Exemplo GTK 4 em C");
    gtk_window_set_default_size(GTK_WINDOW(window), 400, 300);
    
    // 2. Criar a Box Vertical (Container)
    // O GtkBox organiza os widgets vertical ou horizontalmente
    box = gtk_box_new(GTK_ORIENTATION_VERTICAL, 10); // Espaçamento de 10 pixels
    gtk_widget_set_margin_start(box, 10);
    gtk_widget_set_margin_end(box, 10);
    gtk_widget_set_margin_top(box, 10);
    gtk_widget_set_margin_bottom(box, 10);
    
    // Adicionar a box à janela
    gtk_window_set_child(GTK_WINDOW(window), box);

    // 3. Header Label (GtkLabel)
    label_header = gtk_label_new("Exemplo Básico GTK 4");
    // Adiciona o label ao topo da box
    gtk_box_append(GTK_BOX(box), label_header);
    
    // 4. Botão 1 (GtkButton)
    button1 = gtk_button_new_with_label("Clique Aqui - Botão 1");
    // Conectar o sinal 'clicked' ao callback
    g_signal_connect(button1, "clicked", G_CALLBACK(on_button1_clicked), NULL);
    gtk_box_append(GTK_BOX(box), button1);

    // 5. Botão 2 (GtkButton)
    button2 = gtk_button_new_with_label("Clique Aqui - Botão 2");
    // Conectar o sinal 'clicked' ao callback
    g_signal_connect(button2, "clicked", G_CALLBACK(on_button2_clicked), NULL);
    gtk_box_append(GTK_BOX(box), button2);

    // 6. Status Label (GtkLabel)
    status_label = gtk_label_new("Status: Aplicação iniciada.");
    gtk_widget_set_halign(status_label, GTK_ALIGN_START); // Alinha o texto à esquerda
    gtk_box_append(GTK_BOX(box), status_label);

    // 7. Mostrar a Janela (no GTK 4, só precisa mostrar a janela principal)
    gtk_window_present(GTK_WINDOW(window));
}

// --- Função Main ---
int main(int argc, char **argv) {
    GtkApplication *app;
    int status;

    g_print("Iniciando aplicação GTK 4 em C...\n");

    // Cria o objeto aplicação
    // "org.gtk.exemplo" é o ID da aplicação (semelhante ao que você usou em GTKmm)
    app = gtk_application_new("org.gtk.exemplo", G_APPLICATION_DEFAULT_FLAGS);
    
    // Conectar o sinal 'activate' à função que constrói a UI
    g_signal_connect(app, "activate", G_CALLBACK(activate), NULL);
    
    // Executar a aplicação
    status = g_application_run(G_APPLICATION(app), argc, argv);
    
    // Liberar o objeto aplicação
    g_object_unref(app);
    
    return status;
}
