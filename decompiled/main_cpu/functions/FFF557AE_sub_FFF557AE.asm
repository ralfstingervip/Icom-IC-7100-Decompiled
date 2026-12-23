; ============================================================================
; Function: sub_FFF557AE
; Address:  0xFFF557AE - 0xFFF5583B (size=146 bytes, chunks=2)
; Callees (3):
;   -> 0xFFF55841 (sub_FFF5583B) [Code_Near_Jump]
;   -> 0xFFF55843 (sub_FFF37B63) [Code_Near_Jump]
;   -> 0xFFF5589B (sub_FFF5589B) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF557AE..0xFFF5583B ---
sub_FFF557AE:
  FFF557AE  F407              btst    #7, [sp].b
  FFF557B0  FCDB52            scgeu.l r5
  FFF557B3  EF57              mov.l   r5, r7
  FFF557B5  6144              cmp     #4, r4
  FFF557B7  3B8100            bne.w   loc_FFF55838  ; XREF OUT: 0xFFF55838:loc_FFF55838
  FFF557BA  2E49              bra.b   loc_FFF55803  ; XREF OUT: 0xFFF55803:loc_FFF55803
  FFF557BC  F406              btst    #6, [sp].b
  FFF557BE  FCDB52            scgeu.l r5
  FFF557C1  388000            bra.w   loc_FFF55841  ; XREF OUT: 0xFFF55841:loc_FFF55841
  FFF557C4  F405              btst    #5, [sp].b
  FFF557C6  FCDB52            scgeu.l r5
  FFF557C9  2E21              bra.b   loc_FFF557EA  ; XREF OUT: 0xFFF557EA:loc_FFF557EA
  FFF557CB  F404              btst    #4, [sp].b
  FFF557CD  FCDB52            scgeu.l r5
  FFF557D0  EF57              mov.l   r5, r7
  FFF557D2  B02D              movu.b  1[r2], r5
  FFF557D4  6115              cmp     #1, r5
  FFF557D6  2962              blt.b   loc_FFF55838  ; XREF OUT: 0xFFF55838:loc_FFF55838
  FFF557D8  75551A            cmp     #1Ah, r5
  FFF557DB  2A5D              bgt.b   loc_FFF55838  ; XREF OUT: 0xFFF55838:loc_FFF55838
  FFF557DD  2E66              bra.b   loc_FFF55843  ; XREF OUT: 0xFFF55843:loc_FFF55843
  FFF557DF  F403              btst    #3, [sp].b
  FFF557E1  FCDB52            scgeu.l r5
  FFF557E4  0E                bra.s   loc_FFF557EA  ; XREF OUT: 0xFFF557EA:loc_FFF557EA
  FFF557E5  F402              btst    #2, [sp].b
  FFF557E7  FCDB52            scgeu.l r5
loc_FFF557EA:
  ; XREF IN: 0xFFF557C9(Code_Near_Jump), 0xFFF557E4(Code_Near_Jump)
  FFF557EA  EF57              mov.l   r5, r7
  FFF557EC  2E17              bra.b   loc_FFF55803  ; XREF OUT: 0xFFF55803:loc_FFF55803
  FFF557EE  F401              btst    #1, [sp].b
  FFF557F0  FCDB52            scgeu.l r5
  FFF557F3  EF57              mov.l   r5, r7
  FFF557F5  B02D              movu.b  1[r2], r5
  FFF557F7  75551A            cmp     #1Ah, r5
  FFF557FA  2A3E              bgt.b   loc_FFF55838  ; XREF OUT: 0xFFF55838:loc_FFF55838
  FFF557FC  399F00            bsr.w   sub_FFF5589B  ; XREF OUT: 0xFFF5589B:sub_FFF5589B
  FFF557FF  6121              cmp     #2, r1
  FFF55801  2142              bne.b   loc_FFF55843  ; XREF OUT: 0xFFF55843:loc_FFF55843
loc_FFF55803:
  ; XREF IN: 0xFFF557BA(Code_Near_Jump), 0xFFF557EC(Code_Near_Jump)
  FFF55803  FB221AF20000      mov.l   #byte_F21A, r2  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55809  B125              movu.b  4[r2], r5
  FFF5580B  6105              cmp     #0, r5
  FFF5580D  202B              beq.b   loc_FFF55838  ; XREF OUT: 0xFFF55838:loc_FFF55838
  FFF5580F  2E34              bra.b   loc_FFF55843  ; XREF OUT: 0xFFF55843:loc_FFF55843
  FFF55811  F400              btst    #0, [sp].b
  FFF55813  FCDB52            scgeu.l r5
  FFF55816  EF57              mov.l   r5, r7
  FFF55818  FB521AF20000      mov.l   #byte_F21A, r5  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF5581E  F55766            btst    #7, 66h[r5].b
  FFF55821  2017              beq.b   loc_FFF55838  ; XREF OUT: 0xFFF55838:loc_FFF55838
  FFF55823  2E20              bra.b   loc_FFF55843  ; XREF OUT: 0xFFF55843:loc_FFF55843
  FFF55825  F50701            btst    #7, 1[sp].b
  FFF55828  FCDB52            scgeu.l r5
  FFF5582B  EF57              mov.l   r5, r7
  FFF5582D  FB521AF20000      mov.l   #byte_F21A, r5  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55833  F55766            btst    #7, 66h[r5].b
  FFF55836  200D              beq.b   loc_FFF55843  ; XREF OUT: 0xFFF55843:loc_FFF55843
loc_FFF55838:
  ; XREF IN: 0xFFF557B7(Code_Near_Jump), 0xFFF557D6(Code_Near_Jump), 0xFFF557DB(Code_Near_Jump), 0xFFF557FA(Code_Near_Jump), 0xFFF5580D(Code_Near_Jump), 0xFFF55821(Code_Near_Jump)
  FFF55838  6617              mov.l   #1, r7
  FFF5583A  09                bra.s   loc_FFF55843  ; XREF OUT: 0xFFF55843:loc_FFF55843
; --- Chunk 0xFFF55843..0xFFF55848 ---
loc_FFF55843:
  ; XREF IN: 0xFFF557A0(Code_Near_Jump), 0xFFF557DD(Code_Near_Jump), 0xFFF55801(Code_Near_Jump), 0xFFF5580F(Code_Near_Jump), 0xFFF55823(Code_Near_Jump), 0xFFF55836(Code_Near_Jump), 0xFFF5583A(Code_Near_Jump)
  FFF55843  5B71              movu.b  r7, r1
  FFF55845  3F6805            rtsd    #14h, r6-r8
