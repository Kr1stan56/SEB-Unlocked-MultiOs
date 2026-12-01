/*
 * Copyright (c) 2025 ETH Zürich, IT Services
 *
 * This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/.
 */

using System.Threading.Tasks;
using System.Windows.Input;
using SafeExamBrowser.Logging.Contracts;
using SafeExamBrowser.UserInterface.Contracts.Shell;
using SafeExamBrowser.UserInterface.Contracts.Shell.Events;
using SafeExamBrowser.WindowsApi.Contracts;
using SafeExamBrowser.WindowsApi.Contracts.Events;

namespace SafeExamBrowser.UserInterface.Shared.Activators
{
	public class PanicButtonActivator : KeyboardActivator, IPanicButtonActivator
	{
		private readonly ILogger logger;

		private bool P, LeftCtrl, RightCtrl;

		public event ActivatorEventHandler Activated;

		public PanicButtonActivator(ILogger logger, INativeMethods nativeMethods) : base(nativeMethods)
		{
			this.logger = logger;
		}

		protected override void OnBeforeResume()
		{
			P = false;
			LeftCtrl = false;
			RightCtrl = false;
		}

		protected override bool Process(Key key, KeyModifier modifier, KeyState state)
		{
			var changed = false;
			var pressed = state == KeyState.Pressed;

			switch (key)
			{
				case Key.P:
					changed = P != pressed;
					P = pressed;
					break;
				case Key.LeftCtrl:
					changed = LeftCtrl != pressed;
					LeftCtrl = pressed;
					break;
				case Key.RightCtrl:
					changed = RightCtrl != pressed;
					RightCtrl = pressed;
					break;
			}

			var panicSequence = P && (LeftCtrl || RightCtrl);

			if (panicSequence && changed)
			{
				Task.Run(() =>
				{
					logger.Info("Detected panic button sequence (Ctrl+P).");
					Activated?.Invoke();
				});

				return true;
			}

			return false;
		}
	}
}
