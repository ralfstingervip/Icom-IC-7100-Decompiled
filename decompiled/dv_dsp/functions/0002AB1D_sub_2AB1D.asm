; ============================================================================
; Function: sub_2AB1D
; Address:  0x0002AB1D - 0x0002AB5B (size=62 bytes, chunks=1)
; Callers (1):
;   <- 0x0002ABD8 (sub_2AB5B) [Code_Near_Call]
; Callees (1):
;   -> 0x000240D0 (sub_240D0) [Code_Near_Call]
; ============================================================================

sub_2AB1D:
  ; XREF IN: 0x0002ABD8(Code_Near_Call)
  0002AB1D  5066              psh     T2
  0002AB1F  76109A98          mov     #109Ah, AR1
  0002AB23  2356              || mov T1, T2
  0002AB25  3E45              mov     #-4, T1
  0002AB27  134890            || cmp T0 >= AR1, TC1
  0002AB2A  76109A48          mov     #109Ah, T0
  0002AB2E  9EF4              xccpart !TC1
  0002AB30  6C0240D0          call    sub_240D0  ; XREF OUT: 0x000240D0:sub_240D0
  0002AB34  10050A            sfts    AC0, #10
  0002AB37  4409              mov     hi(AC0), AR1
  0002AB39  7AEF020A          mov     #-10FEh << #16, AC0
  0002AB3D  5391              || mov AR1, hi(AC1)
  0002AB3F  2610              sub     AC1, AC0
  0002AB41  7AB7C60A          mov     #-483Ah << #16, AC0
  0002AB45  4505              || mov hi(AC0), T1
  0002AB47  100700            sftl    AC0, #0
  0002AB4A  5804              mpy     T1, AC0
  0002AB4C  7C000656          sub     #6, T2, T1
  0002AB50  5162              || pop T2
  0002AB52  10053B            sfts    AC0, #-5
  0002AB55  5C05              sfts    AC0, T1
  0002AB57  4404              mov     hi(AC0), T0
  0002AB59  4804              ret
