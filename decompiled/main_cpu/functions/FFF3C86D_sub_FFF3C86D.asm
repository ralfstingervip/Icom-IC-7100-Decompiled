; ============================================================================
; Function: sub_FFF3C86D
; Address:  0xFFF3C86D - 0xFFF3C890 (size=35 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF4D226 (sub_FFF4D226) [Code_Near_Call]
;   -> 0xFFF4D14F (sub_FFF4D14F) [Code_Near_Call]
; ============================================================================

sub_FFF3C86D:
  ; XREF IN: 0xFFF86D1C(Data_Offset)
  FFF3C86D  6E67              pushm   r6-r7
  FFF3C86F  EF17              mov.l   r1, r7
  FFF3C871  05B50901          bsr.a   sub_FFF4D226  ; XREF OUT: 0xFFF4D226:sub_FFF4D226
  FFF3C875  6606              mov.l   #0, r6
  FFF3C877  6101              cmp     #0, r1
  FFF3C879  200D              beq.b   loc_FFF3C886  ; XREF OUT: 0xFFF3C886:loc_FFF3C886
  FFF3C87B  05D40801          bsr.a   sub_FFF4D14F  ; XREF OUT: 0xFFF4D14F:sub_FFF4D14F
  FFF3C87F  6101              cmp     #0, r1
  FFF3C881  15                beq.s   loc_FFF3C886  ; XREF OUT: 0xFFF3C886:loc_FFF3C886
  FFF3C882  F87401            mov.b   #1, [r7]
  FFF3C885  0E                bra.s   loc_FFF3C88B  ; XREF OUT: 0xFFF3C88B:loc_FFF3C88B
loc_FFF3C886:
  ; XREF IN: 0xFFF3C879(Code_Near_Jump), 0xFFF3C881(Code_Near_Jump)
  FFF3C886  F87402            mov.b   #2, [r7]
  FFF3C889  6616              mov.l   #1, r6
loc_FFF3C88B:
  ; XREF IN: 0xFFF3C885(Code_Near_Jump)
  FFF3C88B  EF61              mov.l   r6, r1
  FFF3C88D  3F6702            rtsd    #8, r6-r7
