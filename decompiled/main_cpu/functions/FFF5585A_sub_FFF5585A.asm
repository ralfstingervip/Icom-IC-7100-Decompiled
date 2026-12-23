; ============================================================================
; Function: sub_FFF5585A
; Address:  0xFFF5585A - 0xFFF55871 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3722A (sub_FFF37194) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5589B (sub_FFF5589B) [Code_Near_Call]
;   -> 0xFFF55848 (sub_FFF55848) [Code_Near_Call]
; ============================================================================

sub_FFF5585A:
  ; XREF IN: 0xFFF3722A(Code_Near_Call)
  FFF5585A  7EA6              push.l  r6
  FFF5585C  393F00            bsr.w   sub_FFF5589B  ; XREF OUT: 0xFFF5589B:sub_FFF5589B
  FFF5585F  39E9FF            bsr.w   sub_FFF55848  ; XREF OUT: 0xFFF55848:sub_FFF55848
  FFF55862  6606              mov.l   #0, r6
  FFF55864  7701FFFF00        cmp     #0FFFFh, r1
  FFF55869  13                beq.s   loc_FFF5586C  ; XREF OUT: 0xFFF5586C:loc_FFF5586C
  FFF5586A  6666              mov.l   #6, r6
loc_FFF5586C:
  ; XREF IN: 0xFFF55869(Code_Near_Jump)
  FFF5586C  EF61              mov.l   r6, r1
  FFF5586E  3F6601            rtsd    #4, r6-r6
