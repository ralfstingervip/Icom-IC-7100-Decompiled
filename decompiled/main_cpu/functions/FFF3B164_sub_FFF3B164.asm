; ============================================================================
; Function: sub_FFF3B164
; Address:  0xFFF3B164 - 0xFFF3B1A8 (size=68 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6961F (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF69656 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF69767 (sub_FFF69424) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF6B22F (sub_FFF6B22F) [Code_Near_Call]
;   -> 0xFFF6B630 (sub_FFF6B630) [Code_Near_Call]
;   -> 0xFFF6B617 (sub_FFF6B617) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B164:
  ; XREF IN: 0xFFF863D0(Data_Offset)
  FFF3B164  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B16A  5845              movu.b  [r4], r5
  FFF3B16C  6105              cmp     #0, r5
  FFF3B16E  1D                bne.s   loc_FFF3B173  ; XREF OUT: 0xFFF3B173:loc_FFF3B173
  FFF3B16F  05C00003          bsr.a   sub_FFF6B22F  ; XREF OUT: 0xFFF6B22F:sub_FFF6B22F
loc_FFF3B173:
  ; XREF IN: 0xFFF3B16E(Code_Near_Jump), 0xFFF6961F(Code_Near_Call), 0xFFF69656(Code_Near_Call), 0xFFF69767(Code_Near_Call)
  FFF3B173  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3B179  B94D              movu.w  0Ah[r4], r5
  FFF3B17B  755535            cmp     #35h, r5 ; '5'
  FFF3B17E  2129              bne.b   loc_FFF3B1A7  ; XREF OUT: 0xFFF3B1A7:loc_FFF3B1A7
  FFF3B180  05B00403          bsr.a   sub_FFF6B630  ; XREF OUT: 0xFFF6B630:sub_FFF6B630
  FFF3B184  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B18A  D351              mov.w   r1, [r5]
  FFF3B18C  058B0403          bsr.a   sub_FFF6B617  ; XREF OUT: 0xFFF6B617:sub_FFF6B617
  FFF3B190  6101              cmp     #0, r1
  FFF3B192  13                beq.s   loc_FFF3B195  ; XREF OUT: 0xFFF3B195:loc_FFF3B195
  FFF3B193  6011              sub     #1, r1
loc_FFF3B195:
  ; XREF IN: 0xFFF3B192(Code_Near_Jump)
  FFF3B195  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B19B  D341              mov.w   r1, [r4]
  FFF3B19D  6611              mov.l   #1, r1
  FFF3B19F  050E07FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B1A3  044242FD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF3B1A7:
  ; XREF IN: 0xFFF3B17E(Code_Near_Jump)
  FFF3B1A7  02                rts
