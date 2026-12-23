; ============================================================================
; Function: sub_FFF0EC0B
; Address:  0xFFF0EC0B - 0xFFF0EC2B (size=32 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0F22C (sub_FFF0F1D8) [Code_Near_Call]
;   <- 0xFFF0F2E3 (sub_FFF0F289) [Code_Near_Call]
; ============================================================================

sub_FFF0EC0B:
  ; XREF IN: 0xFFF0F22C(Code_Near_Call), 0xFFF0F2E3(Code_Near_Call)
  FFF0EC0B  7EA6              push.l  r6
  FFF0EC0D  EF15              mov.l   r1, r5
  FFF0EC0F  5B26              movu.b  r2, r6
  FFF0EC11  FB12108D0000      mov.l   #byte_8D10, r1  ; XREF OUT: 0x00008D10:byte_8D10
  FFF0EC17  EF63              mov.l   r6, r3
  FFF0EC19  EF52              mov.l   r5, r2
  FFF0EC1B  7F8F              smovf
  FFF0EC1D  FB42568D0000      mov.l   #byte_8D56, r4  ; XREF OUT: 0x00008D56:byte_8D56
  FFF0EC23  C346              mov.b   r6, [r4]
  FFF0EC25  3C4100            mov.b   #0, 1[r4]
  FFF0EC28  3F6601            rtsd    #4, r6-r6
