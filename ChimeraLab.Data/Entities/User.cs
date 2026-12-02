namespace ChimeraLab.Data.Entities;

public class User : BaseEntity
{
    public string Login { get; set; } = null!;
    public string PasswordHash { get; set; } = null!;
    
    public Role Role { get; set; }
    public ICollection<Saved> SavedItems { get; set; } = new List<Saved>();
}