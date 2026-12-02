namespace ChimeraLab.Data.Entities;

public class SavingThrowCreature : BaseEntity
{
    public SavingThrow Save { get; set; }
    public Creature Creature { get; set; }
}