#ifndef NODO_H
#define NODO_H

#include <string>

// Estructura autorreferenciada para la gestión de memoria (Fase 1) 
struct Nodo {
    int id;                 // ID único del "Todo"
    int userId;             // ID del usuario
    char title[200];        // Título (usamos char array para facilitar paso a C++)
    bool completed;         // Estado de la tarea
    
    Nodo* next;         // Puntero al siguiente nodo (Autorreferencia) 

    // Constructor siguiendo principios de POO [cite: 15]
    Nodo(int _id, int _userId, const char* _title, bool _completed) {
        id = _id;
        userId = _userId;
        completed = _completed;
        // Copiar el string de forma segura en memoria nativa
        snprintf(title, sizeof(title), "%s", _title);
        next = nullptr;
    }
};

#endif