using System;
using UnityEngine;
using Verse;

namespace NiceInventoryTabAddOnPreview
{
    [StaticConstructorOnStartup]
    internal static class PreviewTogglePatch
    {
        private const float ButtonStep = 54f;
        private const float ButtonWidth = 46f;
        private static bool drawFailureLogged;

        private static Texture2D CheckedTexture;
        private static Texture2D EmptyTexture;
        private static Texture2D PortraitTexture;
        private static bool texturesLoaded;

        private static void EnsureTexturesLoaded()
        {
            if (texturesLoaded)
            {
                return;
            }

            // Do not request graphics assets during startup. This is called only
            // from the host tab's GUI draw callback on the main thread.
            CheckedTexture = ContentFinder<Texture2D>.Get("NiceInventoryTab/Checkbox_Checked", false);
            EmptyTexture = ContentFinder<Texture2D>.Get("NiceInventoryTab/Checkbox_Empty", false);
            PortraitTexture = ContentFinder<Texture2D>.Get("NiceInventoryTab/Portrait", false);
            texturesLoaded = true;
            Log.Message("[Nice Inventory Tab Add-on: Preview] Toolbar textures loaded on first gear-tab draw.");
        }

        internal static void Postfix(Rect rectButtons, int indent)
        {
            try
            {
                DrawToggle(rectButtons, indent);
            }
            catch (Exception exception)
            {
                if (drawFailureLogged)
                {
                    return;
                }

                drawFailureLogged = true;
                Log.Error($"[Nice Inventory Tab Add-on: Preview] Could not draw the preview toggle: {exception}");
            }
        }

        private static void DrawToggle(Rect rectButtons, int indent)
        {
            EnsureTexturesLoaded();
            Rect buttonRect = new Rect(
                rectButtons.xMax - ButtonStep * (indent + 1),
                rectButtons.y,
                ButtonWidth,
                rectButtons.height);

            Rect checkboxRect = new Rect(
                buttonRect.x,
                buttonRect.y,
                buttonRect.height,
                buttonRect.height);

            Rect iconRect = new Rect(
                buttonRect.xMax - buttonRect.height,
                buttonRect.y,
                buttonRect.height,
                buttonRect.height);

            Texture2D checkboxTexture = PreviewState.IsVisible
                ? CheckedTexture
                : EmptyTexture;

            if (checkboxTexture != null)
            {
                GUI.DrawTexture(checkboxRect, checkboxTexture);
            }

            if (PortraitTexture != null)
            {
                Widgets.DrawTextureFitted(iconRect.ContractedBy(-2f), PortraitTexture, 0.9f);
            }
            else
            {
                Text.Anchor = TextAnchor.MiddleCenter;
                Widgets.Label(iconRect, "P");
                Text.Anchor = TextAnchor.UpperLeft;
            }

            if (Widgets.ButtonInvisible(buttonRect))
            {
                PreviewState.ToggleVisibility();
            }

            TooltipHandler.TipRegion(buttonRect, "NITAP_PreviewToggle".Translate());
        }
    }
}
