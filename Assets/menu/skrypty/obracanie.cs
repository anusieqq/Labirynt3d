using UnityEngine;

public class MouseLook : MonoBehaviour
{
    public Transform cameraHolder;
    public float mouseSensitivity = 100f;
    public float smoothTime = 0.05f;  // czas wyg?adzania

    float xRotation = 0f;

    Vector2 currentMouseDelta;
    Vector2 currentMouseDeltaVelocity; // do wyg?adzania

    void Start()
    {
        Cursor.lockState = CursorLockMode.Locked;
        Cursor.visible = false;
    }

    void Update()
    {
        // Pobierz ruch myszki
        Vector2 targetMouseDelta = new Vector2(Input.GetAxis("Mouse X"), Input.GetAxis("Mouse Y")) * mouseSensitivity * Time.deltaTime;

        // Wyg?ad? ruch myszki (SmoothDamp)
        currentMouseDelta = Vector2.SmoothDamp(currentMouseDelta, targetMouseDelta, ref currentMouseDeltaVelocity, smoothTime);

        // Aktualizuj rotacj? X (góra/dó?)
        xRotation -= currentMouseDelta.y;
        xRotation = Mathf.Clamp(xRotation, -80f, 80f);

        cameraHolder.localRotation = Quaternion.Euler(xRotation, 0f, 0f);

        // Obrót gracza wokó? osi Y (lewo/prawo)
        transform.Rotate(Vector3.up * currentMouseDelta.x);
    }
}
