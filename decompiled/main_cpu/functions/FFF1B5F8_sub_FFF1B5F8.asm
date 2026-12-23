; ============================================================================
; Function: sub_FFF1B5F8
; Address:  0xFFF1B5F8 - 0xFFF1B612 (size=26 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF06529 (sub_FFF0644B) [Code_Near_Call]
;   <- 0xFFF1B815 (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF1B5F8:
  ; XREF IN: 0xFFF06529(Code_Near_Call), 0xFFF1B815(Code_Near_Call)
  FFF1B5F8  FB3208370000      mov.l   #byte_3708, r3  ; XREF OUT: 0x00003708:byte_3708
  FFF1B5FE  3D3100            mov.w   #0, 2[r3]
  FFF1B601  FB4E08C008        mov.l   #byte_8C008, r4  ; XREF OUT: 0x0008C008:byte_8C008
loc_FFF1B606:
  ; XREF IN: 0xFFF1B60F(Code_Near_Jump)
  FFF1B606  F54640            btst    #6, 40h[r4].b
  FFF1B609  18                bne.s   loc_FFF1B611  ; XREF OUT: 0xFFF1B611:loc_FFF1B611
  FFF1B60A  B83D              movu.w  2[r3], r5
  FFF1B60C  755516            cmp     #16h, r5
  FFF1B60F  23F7              bltu.b  loc_FFF1B606  ; XREF OUT: 0xFFF1B606:loc_FFF1B606
loc_FFF1B611:
  ; XREF IN: 0xFFF1B609(Code_Near_Jump)
  FFF1B611  02                rts
