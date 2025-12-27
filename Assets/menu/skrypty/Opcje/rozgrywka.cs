using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.SceneManagement;

public class rozgrMenu : MonoBehaviour
{
    public void rozgrywka()
    {
        SceneManager.LoadSceneAsync(4);
    }
}
