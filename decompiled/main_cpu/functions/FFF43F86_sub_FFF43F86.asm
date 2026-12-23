; ============================================================================
; Function: sub_FFF43F86
; Address:  0xFFF43F86 - 0xFFF43FC3 (size=61 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF441C0 (sub_FFF44187) [Code_Near_Call]
; ============================================================================

sub_FFF43F86:
  ; XREF IN: 0xFFF441C0(Code_Near_Call)
  FFF43F86  FB1208EA0000      mov.l   #byte_EA08, r1  ; XREF OUT: 0x0000EA08:byte_EA08
  FFF43F8C  6683              mov.l   #8, r3
  FFF43F8E  754220            mov.l   #20h, r2 ; ' '
  FFF43F91  7F88              sstr.b
  FFF43F93  FB1200EA0000      mov.l   #byte_EA00, r1  ; XREF OUT: 0x0000EA00:byte_EA00
  FFF43F99  6683              mov.l   #8, r3
  FFF43F9B  754220            mov.l   #20h, r2 ; ' '
  FFF43F9E  7F88              sstr.b
  FFF43FA0  FB1210EA0000      mov.l   #byte_EA10, r1  ; XREF OUT: 0x0000EA10:byte_EA10
  FFF43FA6  6683              mov.l   #8, r3
  FFF43FA8  754220            mov.l   #20h, r2 ; ' '
  FFF43FAB  7F88              sstr.b
  FFF43FAD  FB12F4E90000      mov.l   #byte_E9F4, r1  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF43FB3  66C3              mov.l   #0Ch, r3
  FFF43FB5  754220            mov.l   #20h, r2 ; ' '
  FFF43FB8  7F88              sstr.b
  FFF43FBA  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF43FC0  F052              bset    #2, [r5].b
  FFF43FC2  02                rts
