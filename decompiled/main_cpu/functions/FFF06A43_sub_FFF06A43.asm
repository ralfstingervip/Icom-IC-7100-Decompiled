; ============================================================================
; Function: sub_FFF06A43
; Address:  0xFFF06A43 - 0xFFF06A88 (size=69 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF06A92 (sub_FFF06A88) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF29B50 (sub_FFF29B50) [Code_Near_Call]
; ============================================================================

sub_FFF06A43:
  ; XREF IN: 0xFFF06A92(Code_Near_Call)
  FFF06A43  6E69              pushm   r6-r9
  FFF06A45  5B14              movu.b  r1, r4
  FFF06A47  EF49              mov.l   r4, r9
  FFF06A49  6334              mul     #3, r4
  FFF06A4B  5B25              movu.b  r2, r5
  FFF06A4D  4B45              add     r4, r5
  FFF06A4F  FB62D076F9FF      mov.l   #unk_FFF976D0, r6  ; XREF OUT: 0xFFF976D0:unk_FFF976D0
  FFF06A55  751524            mul     #24h, r5 ; '$'
  FFF06A58  4B56              add     r5, r6
  FFF06A5A  6608              mov.l   #0, r8
  FFF06A5C  FB7278D3F7FF      mov.l   #unk_FFF7D378, r7  ; XREF OUT: 0xFFF7D378:unk_FFF7D378
loc_FFF06A62:
  ; XREF IN: 0xFFF06A81(Code_Near_Jump)
  FFF06A62  4479              cmp     [r7], r9
  FFF06A64  2117              bne.b   loc_FFF06A7B  ; XREF OUT: 0xFFF06A7B:loc_FFF06A7B
  FFF06A66  EF81              mov.l   r8, r1
  FFF06A68  05E83002          bsr.a   sub_FFF29B50  ; XREF OUT: 0xFFF29B50:sub_FFF29B50
  FFF06A6C  6101              cmp     #0, r1
  FFF06A6E  200D              beq.b   loc_FFF06A7B  ; XREF OUT: 0xFFF06A7B:loc_FFF06A7B
  FFF06A70  6011              sub     #1, r1
  FFF06A72  A87E              mov.l   4[r7], r6
  FFF06A74  5B15              movu.b  r1, r5
  FFF06A76  75156C            mul     #6Ch, r5 ; 'l'
  FFF06A79  4B56              add     r5, r6
loc_FFF06A7B:
  ; XREF IN: 0xFFF06A64(Code_Near_Jump), 0xFFF06A6E(Code_Near_Jump)
  FFF06A7B  6218              add     #1, r8
  FFF06A7D  6287              add     #8, r7
  FFF06A7F  6168              cmp     #6, r8
  FFF06A81  29E1              blt.b   loc_FFF06A62  ; XREF OUT: 0xFFF06A62:loc_FFF06A62
  FFF06A83  EF61              mov.l   r6, r1
  FFF06A85  3F6904            rtsd    #10h, r6-r9
