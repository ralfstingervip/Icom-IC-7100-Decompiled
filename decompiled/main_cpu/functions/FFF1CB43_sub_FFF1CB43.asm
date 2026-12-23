; ============================================================================
; Function: sub_FFF1CB43
; Address:  0xFFF1CB43 - 0xFFF1CBB3 (size=112 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1B85B (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF1BA81 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1CBB3 (sub_FFF1CBB3) [Code_Near_Call]
;   -> 0xFFF1CBF9 (sub_FFF1CBF9) [Code_Near_Call]
;   -> 0xFFF24577 (sub_FFF24577) [Code_Near_Call]
;   -> 0xFFF2467D (sub_FFF2467D) [Code_Near_Call]
; ============================================================================

sub_FFF1CB43:
  ; XREF IN: 0xFFF1B85B(Code_Near_Call), 0xFFF1BA81(Code_Near_Call)
  FFF1CB43  397000            bsr.w   sub_FFF1CBB3  ; XREF OUT: 0xFFF1CBB3:sub_FFF1CBB3
  FFF1CB46  39B300            bsr.w   sub_FFF1CBF9  ; XREF OUT: 0xFFF1CBF9:sub_FFF1CBF9
  FFF1CB49  052E7A00          bsr.a   sub_FFF24577  ; XREF OUT: 0xFFF24577:sub_FFF24577
  FFF1CB4D  05307B00          bsr.a   sub_FFF2467D  ; XREF OUT: 0xFFF2467D:sub_FFF2467D
  FFF1CB51  FB4219AB0000      mov.l   #byte_AB19, r4  ; XREF OUT: 0x0000AB19:byte_AB19
  FFF1CB57  5845              movu.b  [r4], r5
  FFF1CB59  6105              cmp     #0, r5
  FFF1CB5B  2027              beq.b   loc_FFF1CB82  ; XREF OUT: 0xFFF1CB82:loc_FFF1CB82
  FFF1CB5D  FB5E88C208        mov.l   #FLASH_FMODR, r5  ; XREF OUT: 0x0008C288:FLASH_FMODR
  FFF1CB62  3C5103            mov.b   #3, 1[r5]
  FFF1CB65  7FB8              clrpsw  i
loc_FFF1CB67:
  ; XREF IN: 0xFFF1CB6C(Code_Near_Jump)
  FFF1CB67  FD6A05            mvfc    psw, r5
  FFF1CB6A  7D05              btst    #10h, r5
  FFF1CB6C  21FB              bne.b   loc_FFF1CB67  ; XREF OUT: 0xFFF1CB67:loc_FFF1CB67
  FFF1CB6E  FB5E288008        mov.l   #WDT_TCSR_WINA, r5  ; XREF OUT: 0x00088028:WDT_TCSR_WINA
  FFF1CB73  F859FFA5          mov.w   #-5A01h, [r5]
  FFF1CB77  F859FE5A          mov.w   #5AFEh, [r5]
  FFF1CB7B  F959015F5A        mov.w   #5A5Fh, 2[r5]
loc_FFF1CB80:
  ; XREF IN: 0xFFF1CB80(Code_Near_Jump)
  FFF1CB80  2E00              bra.b   loc_FFF1CB80  ; XREF OUT: 0xFFF1CB80:loc_FFF1CB80
loc_FFF1CB82:
  ; XREF IN: 0xFFF1CB5B(Code_Near_Jump)
  FFF1CB82  FB52A8B50000      mov.l   #byte_B5A8, r5  ; XREF OUT: 0x0000B5A8:byte_B5A8
  FFF1CB88  B05D              movu.b  1[r5], r5
  FFF1CB8A  FB42D0B10000      mov.l   #byte_B1D0, r4  ; XREF OUT: 0x0000B1D0:byte_B1D0
  FFF1CB90  804D              mov.b   r5, 1[r4]
  FFF1CB92  FB12D2B10000      mov.l   #byte_B1D2, r1  ; XREF OUT: 0x0000B1D2:byte_B1D2
  FFF1CB98  FB22AAB50000      mov.l   #byte_B5AA, r2  ; XREF OUT: 0x0000B5AA:byte_B5AA
  FFF1CB9E  6663              mov.l   #6, r3
  FFF1CBA0  7F8F              smovf
  FFF1CBA2  FB12D8B10000      mov.l   #byte_B1D8, r1  ; XREF OUT: 0x0000B1D8:byte_B1D8
  FFF1CBA8  FB22B0B50000      mov.l   #byte_B5B0, r2  ; XREF OUT: 0x0000B5B0:byte_B5B0
  FFF1CBAE  6663              mov.l   #6, r3
  FFF1CBB0  7F8F              smovf
  FFF1CBB2  02                rts
