namespace ChimeraLab.Data.Entities;

public class LanguageCreature : BaseEntity
{
    public Language Language { get; set; }
    public Creature Creature { get; set; }
    public bool CanSpeak { get; set; }
}