using UnityEngine;

/// <summary>
/// Simple health component for players and enemies.
/// </summary>
public class Health : MonoBehaviour
{
    [SerializeField] private int maxHealth = 100;

    public int CurrentHealth { get; private set; }
    public int MaxHealth => maxHealth;
    public bool IsDefeated => CurrentHealth <= 0;

    private void Awake()
    {
        CurrentHealth = Mathf.Max(1, maxHealth);
    }

    public void TakeDamage(int amount)
    {
        if (IsDefeated || amount <= 0)
            return;

        CurrentHealth = Mathf.Max(0, CurrentHealth - amount);

        if (IsDefeated)
            Debug.Log($"{name} has been defeated.");
    }

    public void RestoreHealth()
    {
        CurrentHealth = Mathf.Max(1, maxHealth);
    }
}
