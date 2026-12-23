/// Events du BLoC items (fichier dedie).
sealed class ItemsEvent {
  const ItemsEvent();
}

class ItemsLoadRequested extends ItemsEvent {
  const ItemsLoadRequested();
}

class ItemsNextPageRequested extends ItemsEvent {
  const ItemsNextPageRequested();
}
