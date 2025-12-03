"""
Views for the notes app.
"""
from django.views.generic import ListView, DetailView, CreateView, UpdateView, DeleteView
from django.contrib.messages.views import SuccessMessageMixin
from django.urls import reverse_lazy
from django.contrib import messages
from .models import Note
from .forms import NoteForm


class NoteListView(ListView):
    """Display a list of all notes."""
    model = Note
    template_name = 'notes/notes_list.html'
    context_object_name = 'notes'
    paginate_by = 12


class NoteDetailView(DetailView):
    """Display a single note detail."""
    model = Note
    template_name = 'notes/note_detail.html'
    context_object_name = 'note'


class NoteCreateView(SuccessMessageMixin, CreateView):
    """Create a new note."""
    model = Note
    form_class = NoteForm
    template_name = 'notes/note_form.html'
    success_url = reverse_lazy('note_list')
    success_message = 'Note created successfully!'

    def get_context_data(self, **kwargs):
        context = super().get_context_data(**kwargs)
        context['action'] = 'Create'
        return context


class NoteUpdateView(SuccessMessageMixin, UpdateView):
    """Update an existing note."""
    model = Note
    form_class = NoteForm
    template_name = 'notes/note_form.html'
    success_message = 'Note updated successfully!'

    def get_success_url(self):
        return reverse_lazy('note_detail', kwargs={'pk': self.object.pk})

    def get_context_data(self, **kwargs):
        context = super().get_context_data(**kwargs)
        context['action'] = 'Update'
        return context


class NoteDeleteView(SuccessMessageMixin, DeleteView):
    """Delete a note."""
    model = Note
    template_name = 'notes/note_confirm_delete.html'
    success_url = reverse_lazy('note_list')
    success_message = 'Note deleted successfully!'

