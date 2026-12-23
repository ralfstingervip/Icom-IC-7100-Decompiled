; ============================================================================
; Function: sub_FFF29BAE
; Address:  0xFFF29BAE - 0xFFF29BF3 (size=69 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF08D4C (sub_FFF08C88) [Code_Near_Call]
;   <- 0xFFF0D08E (sub_FFF0D035) [Code_Near_Call]
;   <- 0xFFF0D8F7 (sub_FFF0D8E7) [Code_Near_Call]
;   <- 0xFFF2B4D7 (sub_FFF2B47F) [Code_Near_Call]
;   <- 0xFFF3E8C6 (sub_FFF3E8BD) [Code_Near_Call]
;   <- 0xFFF3F737 (sub_FFF3F726) [Code_Near_Call]
;   <- 0xFFF3F763 (sub_FFF3F752) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF29B69 (sub_FFF29B69) [Code_Near_Call]
;   -> 0xFFF29B9C (sub_FFF29B9C) [Code_Near_Call]
; ============================================================================

sub_FFF29BAE:
  ; XREF IN: 0xFFF08D4C(Code_Near_Call), 0xFFF0D08E(Code_Near_Call), 0xFFF0D8F7(Code_Near_Call), 0xFFF2B4D7(Code_Near_Call), 0xFFF3E8C6(Code_Near_Call), 0xFFF3F737(Code_Near_Call), 0xFFF3F763(Code_Near_Call)
  FFF29BAE  6E67              pushm   r6-r7
  FFF29BB0  39B9FF            bsr.w   sub_FFF29B69  ; XREF OUT: 0xFFF29B69:sub_FFF29B69
  FFF29BB3  FB421AAF0000      mov.l   #byte_AF1A, r4  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF29BB9  F447              btst    #7, [r4].b
  FFF29BBB  FCDB52            scgeu.l r5
  FFF29BBE  6606              mov.l   #0, r6
  FFF29BC0  EF17              mov.l   r1, r7
  FFF29BC2  6121              cmp     #2, r1
  FFF29BC4  17                beq.s   loc_FFF29BCB  ; XREF OUT: 0xFFF29BCB:loc_FFF29BCB
  FFF29BC5  6141              cmp     #4, r1
  FFF29BC7  14                beq.s   loc_FFF29BCB  ; XREF OUT: 0xFFF29BCB:loc_FFF29BCB
  FFF29BC8  6151              cmp     #5, r1
  FFF29BCA  1E                bne.s   loc_FFF29BD0  ; XREF OUT: 0xFFF29BD0:loc_FFF29BD0
loc_FFF29BCB:
  ; XREF IN: 0xFFF29BC4(Code_Near_Jump), 0xFFF29BC7(Code_Near_Jump)
  FFF29BCB  6105              cmp     #0, r5
  FFF29BCD  13                beq.s   loc_FFF29BD0  ; XREF OUT: 0xFFF29BD0:loc_FFF29BD0
  FFF29BCE  6616              mov.l   #1, r6
loc_FFF29BD0:
  ; XREF IN: 0xFFF29BCA(Code_Near_Jump), 0xFFF29BCD(Code_Near_Jump)
  FFF29BD0  6105              cmp     #0, r5
  FFF29BD2  12                beq.s   loc_FFF29BDC  ; XREF OUT: 0xFFF29BDC:loc_FFF29BDC
  FFF29BD3  39C9FF            bsr.w   sub_FFF29B9C  ; XREF OUT: 0xFFF29B9C:sub_FFF29B9C
  FFF29BD6  6121              cmp     #2, r1
  FFF29BD8  2804              bge.b   loc_FFF29BDC  ; XREF OUT: 0xFFF29BDC:loc_FFF29BDC
  FFF29BDA  6616              mov.l   #1, r6
loc_FFF29BDC:
  ; XREF IN: 0xFFF29BD2(Code_Near_Jump), 0xFFF29BD8(Code_Near_Jump)
  FFF29BDC  6177              cmp     #7, r7
  FFF29BDE  15                beq.s   loc_FFF29BE3  ; XREF OUT: 0xFFF29BE3:loc_FFF29BE3
  FFF29BDF  6167              cmp     #6, r7
  FFF29BE1  210D              bne.b   loc_FFF29BEE  ; XREF OUT: 0xFFF29BEE:loc_FFF29BEE
loc_FFF29BE3:
  ; XREF IN: 0xFFF29BDE(Code_Near_Jump)
  FFF29BE3  FB421AAF0000      mov.l   #byte_AF1A, r4  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF29BE9  F441              btst    #1, [r4].b
  FFF29BEB  13                beq.s   loc_FFF29BEE  ; XREF OUT: 0xFFF29BEE:loc_FFF29BEE
  FFF29BEC  6606              mov.l   #0, r6
loc_FFF29BEE:
  ; XREF IN: 0xFFF29BE1(Code_Near_Jump), 0xFFF29BEB(Code_Near_Jump)
  FFF29BEE  EF61              mov.l   r6, r1
  FFF29BF0  3F6702            rtsd    #8, r6-r7
