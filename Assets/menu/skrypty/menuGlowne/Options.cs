using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.SceneManagement;

public class MenuOpcji : MonoBehaviour
{
    public void Options()
    {
        SceneManager.LoadSceneAsync(1);
    }
}
