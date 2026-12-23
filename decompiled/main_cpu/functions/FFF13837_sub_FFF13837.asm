; ============================================================================
; Function: sub_FFF13837
; Address:  0xFFF13837 - 0xFFF13887 (size=119 bytes, chunks=2)
; Callers (28):
;   <- 0xFFF12704 (sub_FFF126F2) [Code_Near_Call]
;   <- 0xFFF1276F (sub_FFF1272E) [Code_Near_Call]
;   <- 0xFFF1340D (sub_FFF133E1) [Code_Near_Call]
;   <- 0xFFF1343D (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF13449 (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF134ED (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF134F9 (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF13505 (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF13511 (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF1351D (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF13529 (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF13535 (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF13541 (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF1354D (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF13560 (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF13575 (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF13581 (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF1358D (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF13599 (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF135A5 (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF135B1 (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF135BD (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF135C9 (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF135D5 (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF13663 (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF1376D (sub_FFF1374C) [Code_Near_Call]
;   <- 0xFFF137E7 (sub_FFF137C6) [Code_Near_Call]
;   <- 0xFFF138ED (sub_FFF19693) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF01F6E (sub_FFF01F6E) [Code_Near_Call]
;   -> 0xFFF017D1 (sub_FFF017D1) [Code_Near_Call]
;   -> 0xFFF024BF (sub_FFF024BF) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF13837..0xFFF13887 ---
sub_FFF13837:
  ; XREF IN: 0xFFF12704(Code_Near_Call), 0xFFF1276F(Code_Near_Call), 0xFFF1340D(Code_Near_Call), 0xFFF1343D(Code_Near_Call), 0xFFF13449(Code_Near_Call), 0xFFF134ED(Code_Near_Call), 0xFFF134F9(Code_Near_Call), 0xFFF13505(Code_Near_Call), ... (+20)
  FFF13837  7EA6              push.l  r6
  FFF13839  EF16              mov.l   r1, r6
  FFF1383B  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
loc_FFF13840:
  ; XREF IN: 0xFFF13846(Code_Near_Jump)
  FFF13840  F5407C            btst    #0, 7Ch[r4].b
  FFF13843  FCDB52            scgeu.l r5
  FFF13846  20FA              beq.b   loc_FFF13840  ; XREF OUT: 0xFFF13840:loc_FFF13840
  FFF13848  6631              mov.l   #3, r1
  FFF1384A  0524E7FE          bsr.a   sub_FFF01F6E  ; XREF OUT: 0xFFF01F6E:sub_FFF01F6E
  FFF1384E  FB5E08C008        mov.l   #byte_8C008, r5  ; XREF OUT: 0x0008C008:byte_8C008
  FFF13853  F15820            bclr    #0, 20h[r5].b
  FFF13856  F15320            bset    #3, 20h[r5].b
  FFF13859  03                nop
  FFF1385A  03                nop
  FFF1385B  03                nop
  FFF1385C  03                nop
  FFF1385D  03                nop
  FFF1385E  03                nop
  FFF1385F  03                nop
  FFF13860  03                nop
  FFF13861  03                nop
  FFF13862  03                nop
  FFF13863  F15020            bset    #0, 20h[r5].b
  FFF13866  F15820            bclr    #0, 20h[r5].b
  FFF13869  EF61              mov.l   r6, r1
  FFF1386B  F15B20            bclr    #3, 20h[r5].b
  FFF1386E  0563DFFE          bsr.a   sub_FFF017D1  ; XREF OUT: 0xFFF017D1:sub_FFF017D1
  FFF13872  6631              mov.l   #3, r1
  FFF13874  054BECFE          bsr.a   sub_FFF024BF  ; XREF OUT: 0xFFF024BF:sub_FFF024BF
  FFF13878  6611              mov.l   #1, r1
  FFF1387A  05F4E6FE          bsr.a   sub_FFF01F6E  ; XREF OUT: 0xFFF01F6E:sub_FFF01F6E
  FFF1387E  75413D            mov.l   #3Dh, r1 ; '='
  FFF13881  7EB6              pop     r6
  FFF13883  0451CC02          bra.a   loc_FFF404D4  ; XREF OUT: 0xFFF404D4:loc_FFF404D4
; --- Chunk 0xFFF404D4..0xFFF404FB ---
loc_FFF404D4:
  ; XREF IN: 0xFFF13883(Code_Near_Jump)
  FFF404D4  6040              sub     #4, sp
  FFF404D6  E301              mov.l   r1, var_s0[sp]
  FFF404D8  D301              mov.w   r1, var_s0[sp]
  FFF404DA  7FB8              clrpsw  i
loc_FFF404DC:
  ; XREF IN: 0xFFF404E1(Code_Near_Jump)
  FFF404DC  FD6A05            mvfc    psw, r5
  FFF404DF  7D05              btst    #10h, r5
  FFF404E1  21FB              bne.b   loc_FFF404DC  ; XREF OUT: 0xFFF404DC:loc_FFF404DC
  FFF404E3  FB3E408108        mov.l   #byte_88140, r3  ; XREF OUT: 0x00088140:byte_88140
  FFF404E8  B8BC              movu.w  6[r3], r4
  FFF404EA  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF404EF  06C804            add     [sp].uw, r4
  FFF404F2  91B4              mov.w   r4, 0Ch[r3]
  FFF404F4  F1587C            bclr    #0, 7Ch[r5].b
  FFF404F7  7FA8              setpsw  i
  FFF404F9  6701              rtsd    #1
