; ============================================================================
; Function: sub_FFF25D6C
; Address:  0xFFF25D6C - 0xFFF25DAE (size=66 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26674 (sub_FFF2652E) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF36E17 (sub_FFF36E17) [Code_Near_Call]
; ============================================================================

sub_FFF25D6C:
  ; XREF IN: 0xFFF26674(Code_Near_Call)
  FFF25D6C  6E67              pushm   r6-r7
  FFF25D6E  EF17              mov.l   r1, r7
  FFF25D70  05581001          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF25D74  6606              mov.l   #0, r6
  FFF25D76  6101              cmp     #0, r1
  FFF25D78  2019              beq.b   loc_FFF25D91  ; XREF OUT: 0xFFF25D91:loc_FFF25D91
  FFF25D7A  059D1001          bsr.a   sub_FFF36E17  ; XREF OUT: 0xFFF36E17:sub_FFF36E17
  FFF25D7E  6616              mov.l   #1, r6
  FFF25D80  6101              cmp     #0, r1
  FFF25D82  200F              beq.b   loc_FFF25D91  ; XREF OUT: 0xFFF25D91:loc_FFF25D91
  FFF25D84  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF25D8A  F457              btst    #7, [r5].b
  FFF25D8C  FCDB52            scgeu.l r5
  FFF25D8F  EF56              mov.l   r5, r6
loc_FFF25D91:
  ; XREF IN: 0xFFF25D78(Code_Near_Jump), 0xFFF25D82(Code_Near_Jump)
  FFF25D91  5B77              movu.b  r7, r7
  FFF25D93  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25D99  6107              cmp     #0, r7
  FFF25D9B  1A                bne.s   loc_FFF25DA5  ; XREF OUT: 0xFFF25DA5:loc_FFF25DA5
  FFF25D9C  7C06              btst    #0, r6
  FFF25D9E  FCED522A          bmgeu   #3, 2Ah[r5].b
  FFF25DA2  3F6702            rtsd    #8, r6-r7
loc_FFF25DA5:
  ; XREF IN: 0xFFF25D9B(Code_Near_Jump)
  FFF25DA5  7C06              btst    #0, r6
  FFF25DA7  FCE5522A          bmgeu   #1, 2Ah[r5].b
  FFF25DAB  3F6702            rtsd    #8, r6-r7
