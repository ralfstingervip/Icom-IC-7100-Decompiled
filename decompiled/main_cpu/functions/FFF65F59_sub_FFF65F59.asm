; ============================================================================
; Function: sub_FFF65F59
; Address:  0xFFF65F59 - 0xFFF65F7B (size=76 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF66F51 (sub_FFF66E20) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF65F59..0xFFF65F7B ---
sub_FFF65F59:
  ; XREF IN: 0xFFF66F51(Code_Near_Call)
  FFF65F59  5B11              movu.b  r1, r1
  FFF65F5B  6111              cmp     #1, r1
  FFF65F5D  10                beq.s   loc_FFF65F65  ; XREF OUT: 0xFFF65F65:loc_FFF65F65
  FFF65F5E  6121              cmp     #2, r1
  FFF65F60  15                beq.s   loc_FFF65F65  ; XREF OUT: 0xFFF65F65:loc_FFF65F65
  FFF65F61  6131              cmp     #3, r1
  FFF65F63  210C              bne.b   loc_FFF65F6F  ; XREF OUT: 0xFFF65F6F:loc_FFF65F6F
loc_FFF65F65:
  ; XREF IN: 0xFFF65F5D(Code_Near_Jump), 0xFFF65F60(Code_Near_Jump)
  FFF65F65  FB42D01A0100      mov.l   #byte_11AD0, r4  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF65F6B  C5440102          mov.b   1[r4], 2[r4]
loc_FFF65F6F:
  ; XREF IN: 0xFFF65F63(Code_Near_Jump)
  FFF65F6F  FB42D01A0100      mov.l   #byte_11AD0, r4  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF65F75  B0C1              movu.b  2[r4], r1
  FFF65F77  0427DFFA          bra.a   loc_FFF13E9E  ; XREF OUT: 0xFFF13E9E:loc_FFF13E9E
; --- Chunk 0xFFF13E9E..0xFFF13EC8 ---
loc_FFF13E9E:
  ; XREF IN: 0xFFF65F77(Code_Near_Jump)
  FFF13E9E  6040              sub     #4, sp
  FFF13EA0  5B14              movu.b  r1, r4
  FFF13EA2  FB32908D0000      mov.l   #byte_8D90, r3  ; XREF OUT: 0x00008D90:byte_8D90
  FFF13EA8  E301              mov.l   r1, 4+var_4[sp]
  FFF13EAA  C301              mov.b   r1, 4+var_4[sp]
  FFF13EAC  4434              cmp     [r3], r4
  FFF13EAE  2018              beq.b   loc_FFF13EC6  ; XREF OUT: 0xFFF13EC6:loc_FFF13EC6
  FFF13EB0  7FB8              clrpsw  i
loc_FFF13EB2:
  ; XREF IN: 0xFFF13EB7(Code_Near_Jump)
  FFF13EB2  FD6A05            mvfc    psw, r5
  FFF13EB5  7D05              btst    #10h, r5
  FFF13EB7  21FB              bne.b   loc_FFF13EB2  ; XREF OUT: 0xFFF13EB2:loc_FFF13EB2
  FFF13EB9  C003              mov.b   4+var_4[sp], [r3]
  FFF13EBB  FB42C42C0000      mov.l   #byte_2CC4, r4  ; XREF OUT: 0x00002CC4:byte_2CC4
  FFF13EC1  F84500            mov.w   #0, [r4]
  FFF13EC4  7FA8              setpsw  i
loc_FFF13EC6:
  ; XREF IN: 0xFFF13EAE(Code_Near_Jump)
  FFF13EC6  6701              rtsd    #1
