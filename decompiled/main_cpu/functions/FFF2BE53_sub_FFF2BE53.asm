; ============================================================================
; Function: sub_FFF2BE53
; Address:  0xFFF2BE53 - 0xFFF2BE69 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3BBCE (sub_FFF3BBBE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2BE69 (sub_FFF2BE69) [Code_Near_Call]
; ============================================================================

sub_FFF2BE53:
  ; XREF IN: 0xFFF3BBCE(Code_Near_Call)
  FFF2BE53  391600            bsr.w   sub_FFF2BE69  ; XREF OUT: 0xFFF2BE69:sub_FFF2BE69
  FFF2BE56  FB3252B10000      mov.l   #byte_B152, r3  ; XREF OUT: 0x0000B152:byte_B152
  FFF2BE5C  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2BE62  C5438301          mov.b   83h[r4], 1[r3]
  FFF2BE66  C331              mov.b   r1, [r3]
  FFF2BE68  02                rts
