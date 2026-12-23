; ============================================================================
; Function: sub_FFF3953F
; Address:  0xFFF3953F - 0xFFF395B7 (size=120 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF393C6 (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF39420 (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF39532 (sub_FFF39516) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF02C47 (sub_FFF02C47) [Code_Near_Call]
;   -> 0xFFF02EA8 (sub_FFF02EA8) [Code_Near_Call]
;   -> 0xFFF02FF7 (sub_FFF02FF7) [Code_Near_Call]
;   -> 0xFFF02D76 (sub_FFF02D76) [Code_Near_Call]
;   -> 0xFFF02E13 (sub_FFF02E13) [Code_Near_Call]
;   -> 0xFFF02CF0 (sub_FFF02CF0) [Code_Near_Call]
; ============================================================================

sub_FFF3953F:
  ; XREF IN: 0xFFF393C6(Code_Near_Call), 0xFFF39420(Code_Near_Call), 0xFFF39532(Code_Near_Call)
  FFF3953F  6080              sub     #8, sp
  FFF39541  050697FC          bsr.a   sub_FFF02C47  ; XREF OUT: 0xFFF02C47:sub_FFF02C47
  FFF39545  7541A6            mov.l   #-5Ah, r1
  FFF39548  056099FC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF3954C  05AB9AFC          bsr.a   sub_FFF02FF7  ; XREF OUT: 0xFFF02FF7:sub_FFF02FF7
  FFF39550  C301              mov.b   r1, 8+var_8[sp]
  FFF39552  052498FC          bsr.a   sub_FFF02D76  ; XREF OUT: 0xFFF02D76:sub_FFF02D76
  FFF39556  05A19AFC          bsr.a   sub_FFF02FF7  ; XREF OUT: 0xFFF02FF7:sub_FFF02FF7
  FFF3955A  8009              mov.b   r1, 8+var_7[sp]
  FFF3955C  051A98FC          bsr.a   sub_FFF02D76  ; XREF OUT: 0xFFF02D76:sub_FFF02D76
  FFF39560  05979AFC          bsr.a   sub_FFF02FF7  ; XREF OUT: 0xFFF02FF7:sub_FFF02FF7
  FFF39564  8081              mov.b   r1, 8+var_6[sp]
  FFF39566  051098FC          bsr.a   sub_FFF02D76  ; XREF OUT: 0xFFF02D76:sub_FFF02D76
  FFF3956A  058D9AFC          bsr.a   sub_FFF02FF7  ; XREF OUT: 0xFFF02FF7:sub_FFF02FF7
  FFF3956E  8089              mov.b   r1, 8+var_5[sp]
  FFF39570  050698FC          bsr.a   sub_FFF02D76  ; XREF OUT: 0xFFF02D76:sub_FFF02D76
  FFF39574  05839AFC          bsr.a   sub_FFF02FF7  ; XREF OUT: 0xFFF02FF7:sub_FFF02FF7
  FFF39578  8101              mov.b   r1, 8+var_4[sp]
  FFF3957A  05FC97FC          bsr.a   sub_FFF02D76  ; XREF OUT: 0xFFF02D76:sub_FFF02D76
  FFF3957E  05799AFC          bsr.a   sub_FFF02FF7  ; XREF OUT: 0xFFF02FF7:sub_FFF02FF7
  FFF39582  8109              mov.b   r1, 8+var_3[sp]
  FFF39584  05F297FC          bsr.a   sub_FFF02D76  ; XREF OUT: 0xFFF02D76:sub_FFF02D76
  FFF39588  056F9AFC          bsr.a   sub_FFF02FF7  ; XREF OUT: 0xFFF02FF7:sub_FFF02FF7
  FFF3958C  8181              mov.b   r1, 8+var_2[sp]
  FFF3958E  058598FC          bsr.a   sub_FFF02E13  ; XREF OUT: 0xFFF02E13:sub_FFF02E13
  FFF39592  055E97FC          bsr.a   sub_FFF02CF0  ; XREF OUT: 0xFFF02CF0:sub_FFF02CF0
  FFF39596  7FB8              clrpsw  i
loc_FFF39598:
  ; XREF IN: 0xFFF3959D(Code_Near_Jump)
  FFF39598  FD6A05            mvfc    psw, r5
  FFF3959B  7D05              btst    #10h, r5
  FFF3959D  21FB              bne.b   loc_FFF39598  ; XREF OUT: 0xFFF39598:loc_FFF39598
  FFF3959F  EF02              mov.l   sp, r2
  FFF395A1  FB1207D90000      mov.l   #byte_D907, r1  ; XREF OUT: 0x0000D907:byte_D907
  FFF395A7  6673              mov.l   #7, r3
  FFF395A9  7F8F              smovf
  FFF395AB  7FA8              setpsw  i
  FFF395AD  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF395B3  F054              bset    #4, [r5].b
  FFF395B5  6702              rtsd    #2
