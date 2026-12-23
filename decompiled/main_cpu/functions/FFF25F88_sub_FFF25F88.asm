; ============================================================================
; Function: sub_FFF25F88
; Address:  0xFFF25F88 - 0xFFF25FF7 (size=111 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2668F (sub_FFF2652E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0F91E (sub_FFF0F91E) [Code_Near_Call]
; ============================================================================

sub_FFF25F88:
  ; XREF IN: 0xFFF2668F(Code_Near_Call)
  FFF25F88  6E67              pushm   r6-r7
  FFF25F8A  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF25F90  EF17              mov.l   r1, r7
  FFF25F92  6606              mov.l   #0, r6
  FFF25F94  F454              btst    #4, [r5].b
  FFF25F96  2131              bne.b   loc_FFF25FC7  ; XREF OUT: 0xFFF25FC7:loc_FFF25FC7
  FFF25F98  F453              btst    #3, [r5].b
  FFF25F9A  212D              bne.b   loc_FFF25FC7  ; XREF OUT: 0xFFF25FC7:loc_FFF25FC7
  FFF25F9C  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF25FA2  F447              btst    #7, [r4].b
  FFF25FA4  2125              bne.b   loc_FFF25FC9  ; XREF OUT: 0xFFF25FC9:loc_FFF25FC9
  FFF25FA6  FB42ADD50000      mov.l   #byte_D5AD, r4  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF25FAC  5844              movu.b  [r4], r4
  FFF25FAE  FB12BFD30000      mov.l   #byte_D3BF, r1  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF25FB4  751424            mul     #24h, r4 ; '$'
  FFF25FB7  4B41              add     r4, r1
  FFF25FB9  F455              btst    #5, [r5].b
  FFF25FBB  200E              beq.b   loc_FFF25FC9  ; XREF OUT: 0xFFF25FC9:loc_FFF25FC9
  FFF25FBD  056199FE          bsr.a   sub_FFF0F91E  ; XREF OUT: 0xFFF0F91E:sub_FFF0F91E
  FFF25FC1  6101              cmp     #0, r1
  FFF25FC3  16                beq.s   loc_FFF25FC9  ; XREF OUT: 0xFFF25FC9:loc_FFF25FC9
  FFF25FC4  6626              mov.l   #2, r6
  FFF25FC6  0B                bra.s   loc_FFF25FC9  ; XREF OUT: 0xFFF25FC9:loc_FFF25FC9
loc_FFF25FC7:
  ; XREF IN: 0xFFF25F96(Code_Near_Jump), 0xFFF25F9A(Code_Near_Jump)
  FFF25FC7  6616              mov.l   #1, r6
loc_FFF25FC9:
  ; XREF IN: 0xFFF25FA4(Code_Near_Jump), 0xFFF25FBB(Code_Near_Jump), 0xFFF25FC3(Code_Near_Jump), 0xFFF25FC6(Code_Near_Jump)
  FFF25FC9  5B77              movu.b  r7, r7
  FFF25FCB  6107              cmp     #0, r7
  FFF25FCD  211B              bne.b   loc_FFF25FE8  ; XREF OUT: 0xFFF25FE8:loc_FFF25FE8
  FFF25FCF  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25FD5  593429            movu.b  29h[r3], r4
  FFF25FD8  6436              and     #3, r6
  FFF25FDA  76249F00          and     #9Fh, r4
  FFF25FDE  6C56              shll    #5, r6
  FFF25FE0  5764              or      r6, r4
  FFF25FE2  C73429            mov.b   r4, 29h[r3]
  FFF25FE5  3F6702            rtsd    #8, r6-r7
loc_FFF25FE8:
  ; XREF IN: 0xFFF25FCD(Code_Near_Jump)
  FFF25FE8  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25FEE  6116              cmp     #1, r6
  FFF25FF0  FCFD502A          bmeq    #7, 2Ah[r5].b
  FFF25FF4  3F6702            rtsd    #8, r6-r7
