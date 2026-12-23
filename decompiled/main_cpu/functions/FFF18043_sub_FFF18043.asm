; ============================================================================
; Function: sub_FFF18043
; Address:  0xFFF18043 - 0xFFF18062 (size=31 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1BC98 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF4354A (sub_FFF43542) [Code_Near_Call]
; ============================================================================

sub_FFF18043:
  ; XREF IN: 0xFFF1BC98(Code_Near_Call), 0xFFF4354A(Code_Near_Call)
  FFF18043  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF18049  B0DD              movu.b  3[r5], r5
  FFF1804B  FB3E38C700        mov.l   #byte_C738, r3  ; XREF OUT: 0x0000C738:byte_C738
  FFF18050  6375              mul     #7, r5
  FFF18052  7255FF00          add     #0FFh, r5, r5
  FFF18056  FC2753            divu    r5, r3
  FFF18059  FB52D02C0000      mov.l   #byte_2CD0, r5  ; XREF OUT: 0x00002CD0:byte_2CD0
  FFF1805F  D353              mov.w   r3, [r5]
  FFF18061  02                rts
