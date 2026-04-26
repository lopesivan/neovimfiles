#include <gtk/gtk.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h> // Necessário para strlen

// --- Variáveis Globais (Widgets que precisam ser acessados pelos callbacks) ---
GtkWidget *task_entry;
GtkWidget *list_box;

// --- PROTÓTIPOS (DECLARAÇÕES FORWARD) ---
// Estas linhas informam ao compilador que as funções existem e como são suas assinaturas,
// antes de serem usadas ou definidas.
static void add_task(GtkWidget *widget, gpointer data);
static void remove_task(GtkWidget *widget, gpointer data);
// ----------------------------------------


// --- Função para Remover/Concluir a Tarefa ---
static void remove_task(GtkWidget *widget, gpointer data) {
    // 1. Obter a GtkListBoxRow pai (parent) do botão 'Concluir'
    // O widget pai do botão é o GtkBox horizontal
    GtkWidget *row_box = gtk_widget_get_parent(widget);
    // O widget pai da GtkBox horizontal é o GtkListBoxRow
    GtkWidget *list_row = gtk_widget_get_parent(row_box);
    
    // 2. Remover o GtkListBoxRow do GtkListBox
    gtk_container_remove(GTK_CONTAINER(list_box), list_row);
}


// --- Função para Adicionar uma Tarefa à Lista ---
static void add_task(GtkWidget *widget, gpointer data) {
    const char *task_text;
    GtkWidget *row;
    GtkWidget *task_label;
    GtkWidget *complete_button;
    GtkWidget *row_box;

    // 1. Obter o texto do GtkEntry
    task_text = gtk_entry_get_text(GTK_ENTRY(task_entry));

    // Verificar se o campo está vazio
    if (task_text == NULL || strlen(task_text) == 0) {
        return; // Não faz nada se o campo estiver vazio
    }

    // 2. Criar um GtkBox Horizontal para conter o Label e o Botão de Conclusão
    row_box = gtk_box_new(GTK_ORIENTATION_HORIZONTAL, 5);
    
    // 3. Criar o Label da Tarefa
    task_label = gtk_label_new(task_text);
    gtk_widget_set_hexpand(task_label, TRUE); 
    gtk_widget_set_halign(task_label, GTK_ALIGN_START);
    gtk_box_pack_start(GTK_BOX(row_box), task_label, TRUE, TRUE, 0);

    // 4. Criar o Botão de Conclusão
    complete_button = gtk_button_new_with_label("Concluir");
    
    // Conexão agora funciona porque remove_task foi declarada no topo!
    g_signal_connect(complete_button, "clicked", G_CALLBACK(remove_task), NULL);
    gtk_box_pack_start(GTK_BOX(row_box), complete_button, FALSE, FALSE, 0);

    // 5. Criar um GtkListBoxRow para o novo item
    row = gtk_list_box_row_new();
    gtk_container_add(GTK_CONTAINER(row), row_box);

    // 6. Adicionar a Linha ao GtkListBox
    gtk_container_add(GTK_CONTAINER(list_box), row);

    // 7. Limpar o GtkEntry e mostrar a nova linha
    gtk_entry_set_text(GTK_ENTRY(task_entry), "");
    gtk_widget_show_all(row);
}


// --- Função de Ativação da Aplicação ---
static void activate(GtkApplication *app, gpointer user_data) {
    GtkWidget *window;
    GtkWidget *main_vbox;
    GtkWidget *input_hbox;
    GtkWidget *add_button;
    GtkWidget *scrolled_window;

    // 1. Janela Principal
    window = gtk_application_window_new(app);
    gtk_window_set_title(GTK_WINDOW(window), "GTK 3 Lista de Tarefas");
    gtk_window_set_default_size(GTK_WINDOW(window), 500, 600);
    gtk_container_set_border_width(GTK_CONTAINER(window), 10);

    // 2. GtkBox Vertical Principal
    main_vbox = gtk_box_new(GTK_ORIENTATION_VERTICAL, 10);
    gtk_container_add(GTK_CONTAINER(window), main_vbox);

    // 3. GtkBox Horizontal para a área de Input
    input_hbox = gtk_box_new(GTK_ORIENTATION_HORIZONTAL, 5);
    gtk_box_pack_start(GTK_BOX(main_vbox), input_hbox, FALSE, FALSE, 0);

    // 4. GtkEntry (Campo de Texto para nova tarefa)
    task_entry = gtk_entry_new();
    gtk_box_pack_start(GTK_BOX(input_hbox), task_entry, TRUE, TRUE, 0);

    // 5. Botão Adicionar
    add_button = gtk_button_new_with_label("Adicionar Tarefa");
    g_signal_connect(add_button, "clicked", G_CALLBACK(add_task), NULL);
    g_signal_connect(task_entry, "activate", G_CALLBACK(add_task), NULL);
    gtk_box_pack_start(GTK_BOX(input_hbox), add_button, FALSE, FALSE, 0);

    // 6. GtkScrolledWindow
    scrolled_window = gtk_scrolled_window_new(NULL, NULL);
    gtk_widget_set_vexpand(scrolled_window, TRUE);
    gtk_box_pack_start(GTK_BOX(main_vbox), scrolled_window, TRUE, TRUE, 0);

    // 7. GtkListBox
    list_box = gtk_list_box_new();
    gtk_container_add(GTK_CONTAINER(scrolled_window), list_box);

    // 8. Mostrar todos os widgets
    gtk_widget_show_all(window);
}

// --- Função Main ---
int main(int argc, char **argv) {
    GtkApplication *app;
    int status;

    app = gtk_application_new("com.exemplo.todolistgtk3", G_APPLICATION_DEFAULT_FLAGS);
    g_signal_connect(app, "activate", G_CALLBACK(activate), NULL);
    
    status = g_application_run(G_APPLICATION(app), argc, argv);
    
    g_object_unref(app);
    return status;
}
