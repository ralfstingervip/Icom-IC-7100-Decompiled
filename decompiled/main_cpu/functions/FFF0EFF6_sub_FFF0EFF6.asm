; ============================================================================
; Function: sub_FFF0EFF6
; Address:  0xFFF0EFF6 - 0xFFF0F02E (size=56 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0EAD6 (sub_FFF0EA34) [Code_Near_Call]
;   <- 0xFFF0EB01 (sub_FFF0EA34) [Code_Near_Call]
;   <- 0xFFF0EBF4 (sub_FFF0EBF4) [Code_Near_Call]
; ============================================================================

sub_FFF0EFF6:
  ; XREF IN: 0xFFF0EAD6(Code_Near_Call), 0xFFF0EB01(Code_Near_Call), 0xFFF0EBF4(Code_Near_Call)
  FFF0EFF6  7FB8              clrpsw  i
loc_FFF0EFF8:
  ; XREF IN: 0xFFF0EFFD(Code_Near_Jump)
  FFF0EFF8  FD6A05            mvfc    psw, r5
  FFF0EFFB  7D05              btst    #10h, r5
  FFF0EFFD  21FB              bne.b   loc_FFF0EFF8  ; XREF OUT: 0xFFF0EFF8:loc_FFF0EFF8
  FFF0EFFF  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF0F004  F24F1202          bclr    #7, 212h[r4].b
  FFF0F008  F14897            bclr    #0, 97h[r4].b
  FFF0F00B  7FA8              setpsw  i
  FFF0F00D  FB42078D0000      mov.l   #byte_8D07, r4  ; XREF OUT: 0x00008D07:byte_8D07
  FFF0F013  F84401            mov.b   #1, [r4]
  FFF0F016  6605              mov.l   #0, r5
  FFF0F018  FB42F88C0000      mov.l   #byte_8CF8, r4  ; XREF OUT: 0x00008CF8:byte_8CF8
  FFF0F01E  8145              mov.b   r5, 4[r4]
  FFF0F020  F14F07            bclr    #7, 7[r4].b
  FFF0F023  FB42018D0000      mov.l   #byte_8D01, r4  ; XREF OUT: 0x00008D01:byte_8D01
  FFF0F029  804D              mov.b   r5, 1[r4]
  FFF0F02B  80C5              mov.b   r5, 2[r4]
  FFF0F02D  02                rts
