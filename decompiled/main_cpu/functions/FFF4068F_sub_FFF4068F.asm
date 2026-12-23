; ============================================================================
; Function: sub_FFF4068F
; Address:  0xFFF4068F - 0xFFF406EF (size=96 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF40726 (sub_FFF4070B) [Code_Near_Call]
;   <- 0xFFF40755 (sub_FFF4072C) [Code_Near_Call]
;   <- 0xFFF4077A (sub_FFF40769) [Code_Near_Jump]
; Callees (4):
;   -> 0xFFF7BCA1 (sub_FFF7BCA1) [Code_Near_Call]
;   -> 0xFFF7B729 (sub_FFF7B729) [Code_Near_Call]
;   -> 0xFFF7BCD1 (sub_FFF7BCD1) [Code_Near_Call]
;   -> 0xFFF03199 (sub_FFF03199) [Code_Near_Call]
; ============================================================================

sub_FFF4068F:
  ; XREF IN: 0xFFF40726(Code_Near_Call), 0xFFF40755(Code_Near_Call), 0xFFF4077A(Code_Near_Jump)
  FFF4068F  6080              sub     #8, sp
  FFF40691  E301              mov.l   r1, 8+var_8[sp]
  FFF40693  D301              mov.w   r1, 8+var_8[sp]
  FFF40695  5F11              movu.w  r1, r1
  FFF40697  050AB603          bsr.a   sub_FFF7BCA1  ; XREF OUT: 0xFFF7BCA1:sub_FFF7BCA1
  FFF4069B  EF13              mov.l   r1, r3
  FFF4069D  EF24              mov.l   r2, r4
  FFF4069F  6601              mov.l   #0, r1
  FFF406A1  FB22004CBD41      mov.l   #41BD4C00h, r2
  FFF406A7  0582B003          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF406AB  0526B603          bsr.a   sub_FFF7BCD1  ; XREF OUT: 0xFFF7BCD1:sub_FFF7BCD1
  FFF406AF  5F14              movu.w  r1, r4
  FFF406B1  714502            add     #2, r4, r5
  FFF406B4  6A25              shar    #2, r5
  FFF406B6  FB4226370000      mov.l   #byte_3726, r4  ; XREF OUT: 0x00003726:byte_3726
  FFF406BC  9085              mov.w   r5, 8+var_4[sp]
  FFF406BE  D345              mov.w   r5, [r4]
  FFF406C0  3C4200            mov.b   #0, 2[r4]
  FFF406C3  7FB8              clrpsw  i
loc_FFF406C5:
  ; XREF IN: 0xFFF406CA(Code_Near_Jump)
  FFF406C5  FD6A05            mvfc    psw, r5
  FFF406C8  7D05              btst    #10h, r5
  FFF406CA  21FB              bne.b   loc_FFF406C5  ; XREF OUT: 0xFFF406C5:loc_FFF406C5
  FFF406CC  FB4E508108        mov.l   #byte_88150, r4  ; XREF OUT: 0x00088150:byte_88150
  FFF406D1  B8CD              movu.w  6[r4], r5
  FFF406D3  6611              mov.l   #1, r1
  FFF406D5  06C90502          add     8+var_4[sp].uw, r5
  FFF406D9  9145              mov.w   r5, 8[r4]
  FFF406DB  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF406E0  F1487F            bclr    #0, 7Fh[r4].b
  FFF406E3  F2470F02          bset    #7, 20Fh[r4].b
  FFF406E7  05B22AFC          bsr.a   sub_FFF03199  ; XREF OUT: 0xFFF03199:sub_FFF03199
  FFF406EB  7FA8              setpsw  i
  FFF406ED  6702              rtsd    #2
