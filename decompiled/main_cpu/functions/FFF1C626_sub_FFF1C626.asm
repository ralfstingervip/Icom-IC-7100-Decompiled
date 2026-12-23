; ============================================================================
; Function: sub_FFF1C626
; Address:  0xFFF1C626 - 0xFFF1C6B9 (size=180 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF1B980 (sub_FFF1B771) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0C17D (sub_FFF0C17D) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF1C626..0xFFF1C6B9 ---
sub_FFF1C626:
  ; XREF IN: 0xFFF1B980(Code_Near_Call)
  FFF1C626  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF1C62C  5845              movu.b  [r4], r5
  FFF1C62E  FBF2E0E90000      mov.l   #byte_E9E0, r15  ; XREF OUT: 0x0000E9E0:byte_E9E0
  FFF1C634  F0FA              bclr    #2, [r15].b
  FFF1C636  6105              cmp     #0, r5
  FFF1C638  2065              beq.b   loc_FFF1C69D  ; XREF OUT: 0xFFF1C69D:loc_FFF1C69D
  FFF1C63A  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1C640  5845              movu.b  [r4], r5
  FFF1C642  6105              cmp     #0, r5
  FFF1C644  2165              bne.b   loc_FFF1C6A9  ; XREF OUT: 0xFFF1C6A9:loc_FFF1C6A9
  FFF1C646  0537FBFE          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF1C64A  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1C650  F54001            btst    #0, 1[r4].b
  FFF1C653  FCDB52            scgeu.l r5
  FFF1C656  EF52              mov.l   r5, r2
  FFF1C658  6101              cmp     #0, r1
  FFF1C65A  214F              bne.b   loc_FFF1C6A9  ; XREF OUT: 0xFFF1C6A9:loc_FFF1C6A9
  FFF1C65C  FB3213D60000      mov.l   #byte_D613, r3  ; XREF OUT: 0x0000D613:byte_D613
  FFF1C662  5835              movu.b  [r3], r5
  FFF1C664  6115              cmp     #1, r5
  FFF1C666  2143              bne.b   loc_FFF1C6A9  ; XREF OUT: 0xFFF1C6A9:loc_FFF1C6A9
  FFF1C668  FB52B6B50000      mov.l   #byte_B5B6, r5  ; XREF OUT: 0x0000B5B6:byte_B5B6
  FFF1C66E  F455              btst    #5, [r5].b
  FFF1C670  2039              beq.b   loc_FFF1C6A9  ; XREF OUT: 0xFFF1C6A9:loc_FFF1C6A9
  FFF1C672  715301            add     #1, r5, r3
  FFF1C675  F434              btst    #4, [r3].b
  FFF1C677  2032              beq.b   loc_FFF1C6A9  ; XREF OUT: 0xFFF1C6A9:loc_FFF1C6A9
  FFF1C679  F456              btst    #6, [r5].b
  FFF1C67B  202E              beq.b   loc_FFF1C6A9  ; XREF OUT: 0xFFF1C6A9:loc_FFF1C6A9
  FFF1C67D  7C02              btst    #0, r2
  FFF1C67F  FCE14301          bmltu   #0, 1[r4].b
  FFF1C683  F54001            btst    #0, 1[r4].b
  FFF1C686  FCDB52            scgeu.l r5
  FFF1C689  7C05              btst    #0, r5
  FFF1C68B  FCE54201          bmgeu   #1, 1[r4].b
  FFF1C68F  6105              cmp     #0, r5
  FFF1C691  2018              beq.b   loc_FFF1C6A9  ; XREF OUT: 0xFFF1C6A9:loc_FFF1C6A9
  FFF1C693  FBF2E0E90000      mov.l   #byte_E9E0, r15  ; XREF OUT: 0x0000E9E0:byte_E9E0
  FFF1C699  F0F2              bset    #2, [r15].b
  FFF1C69B  2E0E              bra.b   loc_FFF1C6A9  ; XREF OUT: 0xFFF1C6A9:loc_FFF1C6A9
loc_FFF1C69D:
  ; XREF IN: 0xFFF1C638(Code_Near_Jump)
  FFF1C69D  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1C6A3  F15801            bclr    #0, 1[r5].b
  FFF1C6A6  F15901            bclr    #1, 1[r5].b
loc_FFF1C6A9:
  ; XREF IN: 0xFFF1C644(Code_Near_Jump), 0xFFF1C65A(Code_Near_Jump), 0xFFF1C666(Code_Near_Jump), 0xFFF1C670(Code_Near_Jump), 0xFFF1C677(Code_Near_Jump), 0xFFF1C67B(Code_Near_Jump), 0xFFF1C691(Code_Near_Jump), 0xFFF1C69B(Code_Near_Jump)
  FFF1C6A9  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1C6AF  F55001            btst    #0, 1[r5].b
  FFF1C6B2  FCDB12            scgeu.l r1
  FFF1C6B5  04CB8702          bra.a   loc_FFF44E80  ; XREF OUT: 0xFFF44E80:loc_FFF44E80
; --- Chunk 0xFFF44E80..0xFFF44EA1 ---
loc_FFF44E80:
  ; XREF IN: 0xFFF1C6B5(Code_Near_Jump)
  FFF44E80  FB4265DC0000      mov.l   #byte_DC65, r4  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF44E86  F54701            btst    #7, 1[r4].b
  FFF44E89  FCDB52            scgeu.l r5
  FFF44E8C  5B11              movu.b  r1, r1
  FFF44E8E  4715              cmp     r1, r5
  FFF44E90  2010              beq.b   loc_FFF44EA0  ; XREF OUT: 0xFFF44EA0:loc_FFF44EA0
  FFF44E92  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44E98  F056              bset    #6, [r5].b
  FFF44E9A  7C01              btst    #0, r1
  FFF44E9C  FCFD4201          bmgeu   #7, 1[r4].b
loc_FFF44EA0:
  ; XREF IN: 0xFFF44E90(Code_Near_Jump)
  FFF44EA0  02                rts
