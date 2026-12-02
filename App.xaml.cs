namespace EstacionamientoApp;

public partial class App : Application
{
	public App()
	{
		InitializeComponent();
	}

	protected override Window CreateWindow(IActivationState? activationState)
	{
		return new Window(new EstacionamientoApp.Maui.AppShell());
	}
}