; ============================================================================
; Function: sub_FFF53B67
; Address:  0xFFF53B67 - 0xFFF53B7C (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF37200 (sub_FFF37194) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF53E4D (sub_FFF53E4D) [Code_Near_Call]
;   -> 0xFFF53B57 (sub_FFF53B57) [Code_Near_Call]
; ============================================================================

sub_FFF53B67:
  ; XREF IN: 0xFFF37200(Code_Near_Call)
  FFF53B67  7EA6              push.l  r6
  FFF53B69  39E402            bsr.w   sub_FFF53E4D  ; XREF OUT: 0xFFF53E4D:sub_FFF53E4D
  FFF53B6C  39EBFF            bsr.w   sub_FFF53B57  ; XREF OUT: 0xFFF53B57:sub_FFF53B57
  FFF53B6F  6606              mov.l   #0, r6
  FFF53B71  7551FF            cmp     #-1, r1
  FFF53B74  13                beq.s   loc_FFF53B77  ; XREF OUT: 0xFFF53B77:loc_FFF53B77
  FFF53B75  6676              mov.l   #7, r6
loc_FFF53B77:
  ; XREF IN: 0xFFF53B74(Code_Near_Jump)
  FFF53B77  EF61              mov.l   r6, r1
  FFF53B79  3F6601            rtsd    #4, r6-r6
