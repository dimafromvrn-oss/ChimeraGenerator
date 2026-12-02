namespace ChimeraLab.Data.Entities;

public class CreatureFeat : BaseEntity
{
    public Creature Creature { get; set; }
    public Feat Feat { get; set; }
    public string FeatType { get; set; } = null!;
}