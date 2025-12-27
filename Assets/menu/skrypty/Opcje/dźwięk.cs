using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.SceneManagement;

public class dzwiekMenu : MonoBehaviour
{
    public void Dzwiek()
    {
        SceneManager.LoadSceneAsync(2);
    }
}
