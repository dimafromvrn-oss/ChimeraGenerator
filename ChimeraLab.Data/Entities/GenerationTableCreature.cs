namespace ChimeraLab.Data.Entities;

public class 
    GenerationTableCreature : BaseEntity
{
    public GenerationTable Table { get; set; }
    public Creature Creature { get; set; }
    public int RangeMin { get; set; }
    public int RangeMax { get; set; }
}