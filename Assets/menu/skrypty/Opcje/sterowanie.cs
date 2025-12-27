using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.SceneManagement;

public class sterMenu : MonoBehaviour
{
    public void sterowanie()
    {
        SceneManager.LoadSceneAsync(5);
    }
}
