#include <gtkmm.h>
#include <iostream>

class MinhaJanela : public Gtk::Window {
public:
    MinhaJanela() {
        // Configurar janela
        set_title("Exemplo GTKmm 4.0");
        set_default_size(400, 300);
        
        // Criar box vertical
        m_box.set_orientation(Gtk::Orientation::VERTICAL);
        m_box.set_spacing(10);
        m_box.set_margin(20);
        set_child(m_box);
        
        // Label
        m_label.set_text("Olá, GTKmm 4.0!");
        m_label.set_margin(10);
        m_box.append(m_label);
        
        // Entry (campo de texto)
        m_entry.set_placeholder_text("Digite algo aqui...");
        m_entry.set_margin(10);
        m_box.append(m_entry);
        
        // Botão
        m_button.set_label("Clique aqui");
        m_button.set_margin(10);
        m_button.signal_clicked().connect(
            sigc::mem_fun(*this, &MinhaJanela::ao_clicar_botao)
        );
        m_box.append(m_button);
        
        // Contador
        m_contador_label.set_text("Cliques: 0");
        m_contador_label.set_margin(10);
        m_box.append(m_contador_label);
    }

protected:
    void ao_clicar_botao() {
        m_contador++;
        
        // Obter texto do entry
        auto texto = m_entry.get_text();
        
        // Atualizar labels
        if (!texto.empty()) {
            m_label.set_text("Você digitou: " + std::string(texto));
        } else {
            m_label.set_text("Digite algo no campo acima!");
        }
        
        m_contador_label.set_text("Cliques: " + std::to_string(m_contador));
        
        std::cout << "Botão clicado " << m_contador << " vez(es)" << std::endl;
    }

    // Widgets
    Gtk::Box m_box;
    Gtk::Label m_label;
    Gtk::Entry m_entry;
    Gtk::Button m_button;
    Gtk::Label m_contador_label;
    
    int m_contador = 0;
};

int main(int argc, char* argv[]) {
    auto app = Gtk::Application::create("com.exemplo.gtkmm");
    
    return app->make_window_and_run<MinhaJanela>(argc, argv);
}
