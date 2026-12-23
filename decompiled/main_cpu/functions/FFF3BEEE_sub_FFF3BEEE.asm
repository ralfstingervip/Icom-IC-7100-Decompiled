; ============================================================================
; Function: sub_FFF3BEEE
; Address:  0xFFF3BEEE - 0xFFF3BF39 (size=75 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11D59 (sub_FFF11D3E) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF3BD1D (sub_FFF3BD1D) [Code_Near_Call]
;   -> 0xFFF36ECD (sub_FFF36ECD) [Code_Near_Call]
;   -> 0xFFF10EC0 (sub_FFF10EC0) [Code_Near_Call]
;   -> 0xFFF10EEE (sub_FFF10EEE) [Code_Near_Call]
; ============================================================================

sub_FFF3BEEE:
  ; XREF IN: 0xFFF11D59(Code_Near_Call)
  FFF3BEEE  6E67              pushm   r6-r7
  FFF3BEF0  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3BEF6  5B16              movu.b  r1, r6
  FFF3BEF8  B959              movu.w  0Ah[r5], r1
  FFF3BEFA  6617              mov.l   #1, r7
  FFF3BEFC  3921FE            bsr.w   sub_FFF3BD1D  ; XREF OUT: 0xFFF3BD1D:sub_FFF3BD1D
  FFF3BEFF  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3BF05  B94D              movu.w  0Ah[r4], r5
  FFF3BF07  755524            cmp     #24h, r5 ; '$'
  FFF3BF0A  2A28              bgt.b   loc_FFF3BF32  ; XREF OUT: 0xFFF3BF32:loc_FFF3BF32
  FFF3BF0C  6106              cmp     #0, r6
  FFF3BF0E  1E                bne.s   loc_FFF3BF14  ; XREF OUT: 0xFFF3BF14:loc_FFF3BF14
  FFF3BF0F  F51412            btst    #4, 12h[r1].b
  FFF3BF12  2020              beq.b   loc_FFF3BF32  ; XREF OUT: 0xFFF3BF32:loc_FFF3BF32
loc_FFF3BF14:
  ; XREF IN: 0xFFF3BF0E(Code_Near_Jump)
  FFF3BF14  6106              cmp     #0, r6
  FFF3BF16  16                beq.s   loc_FFF3BF1C  ; XREF OUT: 0xFFF3BF1C:loc_FFF3BF1C
  FFF3BF17  F51312            btst    #3, 12h[r1].b
  FFF3BF1A  2018              beq.b   loc_FFF3BF32  ; XREF OUT: 0xFFF3BF32:loc_FFF3BF32
loc_FFF3BF1C:
  ; XREF IN: 0xFFF3BF16(Code_Near_Jump)
  FFF3BF1C  05B1AFFF          bsr.a   sub_FFF36ECD  ; XREF OUT: 0xFFF36ECD:sub_FFF36ECD
  FFF3BF20  6101              cmp     #0, r1
  FFF3BF22  2110              bne.b   loc_FFF3BF32  ; XREF OUT: 0xFFF3BF32:loc_FFF3BF32
  FFF3BF24  059C4FFD          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF3BF28  6101              cmp     #0, r1
  FFF3BF2A  12                beq.s   loc_FFF3BF34  ; XREF OUT: 0xFFF3BF34:loc_FFF3BF34
  FFF3BF2B  05C34FFD          bsr.a   sub_FFF10EEE  ; XREF OUT: 0xFFF10EEE:sub_FFF10EEE
  FFF3BF2F  6101              cmp     #0, r1
  FFF3BF31  1B                bne.s   loc_FFF3BF34  ; XREF OUT: 0xFFF3BF34:loc_FFF3BF34
loc_FFF3BF32:
  ; XREF IN: 0xFFF3BF0A(Code_Near_Jump), 0xFFF3BF12(Code_Near_Jump), 0xFFF3BF1A(Code_Near_Jump), 0xFFF3BF22(Code_Near_Jump)
  FFF3BF32  6607              mov.l   #0, r7
loc_FFF3BF34:
  ; XREF IN: 0xFFF3BF2A(Code_Near_Jump), 0xFFF3BF31(Code_Near_Jump)
  FFF3BF34  EF71              mov.l   r7, r1
  FFF3BF36  3F6702            rtsd    #8, r6-r7
