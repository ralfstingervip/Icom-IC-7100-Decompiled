; ============================================================================
; Function: sub_FFF23B7A
; Address:  0xFFF23B7A - 0xFFF23BB1 (size=55 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23BF7 (sub_FFF23BB1) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF158B3 (sub_FFF158B3) [Code_Near_Call]
;   -> 0xFFF156DF (sub_FFF156DF) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Call]
; ============================================================================

sub_FFF23B7A:
  ; XREF IN: 0xFFF23BF7(Code_Near_Call), 0xFFF23FBA(Data_Offset)
  FFF23B7A  FB4240050000      mov.l   #byte_540, r4  ; XREF OUT: 0x00000540:byte_540
  FFF23B80  B0C5              movu.b  2[r4], r5
  FFF23B82  6105              cmp     #0, r5
  FFF23B84  19                bne.s   loc_FFF23B8D  ; XREF OUT: 0xFFF23B8D:loc_FFF23B8D
  FFF23B85  052E1DFF          bsr.a   sub_FFF158B3  ; XREF OUT: 0xFFF158B3:sub_FFF158B3
  FFF23B89  6101              cmp     #0, r1
  FFF23B8B  200D              beq.b   loc_FFF23B98  ; XREF OUT: 0xFFF23B98:loc_FFF23B98
loc_FFF23B8D:
  ; XREF IN: 0xFFF23B84(Code_Near_Jump)
  FFF23B8D  FB4240050000      mov.l   #byte_540, r4  ; XREF OUT: 0x00000540:byte_540
  FFF23B93  B0C5              movu.b  2[r4], r5
  FFF23B95  6115              cmp     #1, r5
  FFF23B97  1F                bne.s   loc_FFF23B9E  ; XREF OUT: 0xFFF23B9E:loc_FFF23B9E
loc_FFF23B98:
  ; XREF IN: 0xFFF23B8B(Code_Near_Jump)
  FFF23B98  05471BFF          bsr.a   sub_FFF156DF  ; XREF OUT: 0xFFF156DF:sub_FFF156DF
  FFF23B9C  2E12              bra.b   loc_FFF23BAE  ; XREF OUT: 0xFFF23BAE:loc_FFF23BAE
loc_FFF23B9E:
  ; XREF IN: 0xFFF23B97(Code_Near_Jump)
  FFF23B9E  6603              mov.l   #0, r3
  FFF23BA0  FB22A746F1FF      mov.l   #sub_FFF146A7, r2  ; XREF OUT: 0xFFF146A7:sub_FFF146A7
  FFF23BA6  EF34              mov.l   r3, r4
  FFF23BA8  66B1              mov.l   #0Bh, r1
  FFF23BAA  05C3D3FE          bsr.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
loc_FFF23BAE:
  ; XREF IN: 0xFFF23B9C(Code_Near_Jump)
  FFF23BAE  6601              mov.l   #0, r1
  FFF23BB0  02                rts
