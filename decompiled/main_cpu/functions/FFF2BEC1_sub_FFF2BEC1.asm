; ============================================================================
; Function: sub_FFF2BEC1
; Address:  0xFFF2BEC1 - 0xFFF2BEFF (size=62 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2C013 (sub_FFF2BEFF) [Code_Near_Call]
;   <- 0xFFF2C0CA (sub_FFF2C025) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3BE25 (sub_FFF3BE25) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Jump]
;   -> 0xFFF55D37 (sub_FFF55D37) [Code_Near_Jump]
; ============================================================================

sub_FFF2BEC1:
  ; XREF IN: 0xFFF2C013(Code_Near_Call), 0xFFF2C0CA(Code_Near_Call)
  FFF2BEC1  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2BEC7  B949              movu.w  0Ah[r4], r1
  FFF2BEC9  055CFF00          bsr.a   sub_FFF3BE25  ; XREF OUT: 0xFFF3BE25:sub_FFF3BE25
  FFF2BECD  6121              cmp     #2, r1
  FFF2BECF  1F                bne.s   loc_FFF2BED6  ; XREF OUT: 0xFFF2BED6:loc_FFF2BED6
  FFF2BED0  7541FF            mov.l   #-1, r1
  FFF2BED3  38DAF9            bra.w   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
loc_FFF2BED6:
  ; XREF IN: 0xFFF2BECF(Code_Near_Jump)
  FFF2BED6  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2BEDC  B94D              movu.w  0Ah[r4], r5
  FFF2BEDE  755526            cmp     #26h, r5 ; '&'
  FFF2BEE1  211D              bne.b   loc_FFF2BEFE  ; XREF OUT: 0xFFF2BEFE:loc_FFF2BEFE
  FFF2BEE3  FB421E340000      mov.l   #byte_341E, r4  ; XREF OUT: 0x0000341E:byte_341E
  FFF2BEE9  5C45              movu.w  [r4], r5
  FFF2BEEB  7555FF            cmp     #-1, r5
  FFF2BEEE  2110              bne.b   loc_FFF2BEFE  ; XREF OUT: 0xFFF2BEFE:loc_FFF2BEFE
  FFF2BEF0  FB4222340000      mov.l   #byte_3422, r4  ; XREF OUT: 0x00003422:byte_3422
  FFF2BEF6  5C45              movu.w  [r4], r5
  FFF2BEF8  5B51              movu.b  r5, r1
  FFF2BEFA  043D9E02          bra.a   sub_FFF55D37  ; XREF OUT: 0xFFF55D37:sub_FFF55D37
loc_FFF2BEFE:
  ; XREF IN: 0xFFF2BEE1(Code_Near_Jump), 0xFFF2BEEE(Code_Near_Jump)
  FFF2BEFE  02                rts
