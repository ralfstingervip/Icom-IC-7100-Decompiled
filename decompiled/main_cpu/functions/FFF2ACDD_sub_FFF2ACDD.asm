; ============================================================================
; Function: sub_FFF2ACDD
; Address:  0xFFF2ACDD - 0xFFF2AD40 (size=144 bytes, chunks=2)
; Callers (6):
;   <- 0xFFF07DF2 (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF21D24 (sub_FFF21C64) [Code_Near_Call]
;   <- 0xFFF225F0 (sub_FFF223EC) [Code_Near_Call]
;   <- 0xFFF228B1 (sub_FFF2283B) [Code_Near_Call]
;   <- 0xFFF34133 (sub_FFF34127) [Code_Near_Call]
;   <- 0xFFF3A776 (sub_FFF3A690) [Code_Near_Call]
; Callees (13):
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
;   -> 0xFFF2ADFE (sub_FFF2ADFE) [Code_Near_Call]
;   -> 0xFFF3EF15 (sub_FFF3EF15) [Code_Near_Call]
;   -> 0xFFF6626B (sub_FFF6626B) [Code_Near_Call]
;   -> 0xFFF6F173 (sub_FFF6F173) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF140A9 (sub_FFF140A9) [Code_Near_Call]
;   -> 0xFFF3C566 (sub_FFF3C566) [Code_Near_Call]
;   -> 0xFFF3C582 (sub_FFF3C582) [Code_Near_Call]
;   -> 0xFFF3C5A8 (sub_FFF3C5A8) [Code_Near_Call]
;   -> 0xFFF2B194 (sub_FFF2B194) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF2B808 (sub_FFF2B808) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF2ACDD..0xFFF2AD40 ---
sub_FFF2ACDD:
  ; XREF IN: 0xFFF07DF2(Code_Near_Call), 0xFFF21D24(Code_Near_Call), 0xFFF225F0(Code_Near_Call), 0xFFF228B1(Code_Near_Call), 0xFFF34133(Code_Near_Call), 0xFFF3A776(Code_Near_Call)
  FFF2ACDD  7EA6              push.l  r6
  FFF2ACDF  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2ACE5  C7414B            mov.b   r1, 4Bh[r4]
  FFF2ACE8  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2ACEE  B94D              movu.w  0Ah[r4], r5
  FFF2ACF0  EF16              mov.l   r1, r6
  FFF2ACF2  755516            cmp     #16h, r5
  FFF2ACF5  1F                bne.s   loc_FFF2ACFC  ; XREF OUT: 0xFFF2ACFC:loc_FFF2ACFC
  FFF2ACF6  6611              mov.l   #1, r1
  FFF2ACF8  0561DAFF          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
loc_FFF2ACFC:
  ; XREF IN: 0xFFF2ACF5(Code_Near_Jump)
  FFF2ACFC  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2AD02  F054              bset    #4, [r5].b
  FFF2AD04  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2AD0A  F5564A            btst    #6, 4Ah[r5].b
  FFF2AD0D  202D              beq.b   loc_FFF2AD3A  ; XREF OUT: 0xFFF2AD3A:loc_FFF2AD3A
  FFF2AD0F  5B61              movu.b  r6, r1
  FFF2AD11  39ED00            bsr.w   sub_FFF2ADFE  ; XREF OUT: 0xFFF2ADFE:sub_FFF2ADFE
  FFF2AD14  05014201          bsr.a   sub_FFF3EF15  ; XREF OUT: 0xFFF3EF15:sub_FFF3EF15
  FFF2AD18  6611              mov.l   #1, r1
  FFF2AD1A  053FDAFF          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF2AD1E  054DB503          bsr.a   sub_FFF6626B  ; XREF OUT: 0xFFF6626B:sub_FFF6626B
  FFF2AD22  05514404          bsr.a   sub_FFF6F173  ; XREF OUT: 0xFFF6F173:sub_FFF6F173
  FFF2AD26  05D0DB03          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF2AD2A  057F93FE          bsr.a   sub_FFF140A9  ; XREF OUT: 0xFFF140A9:sub_FFF140A9
  FFF2AD2E  05381801          bsr.a   sub_FFF3C566  ; XREF OUT: 0xFFF3C566:sub_FFF3C566
  FFF2AD32  05501801          bsr.a   sub_FFF3C582  ; XREF OUT: 0xFFF3C582:sub_FFF3C582
  FFF2AD36  05721801          bsr.a   sub_FFF3C5A8  ; XREF OUT: 0xFFF3C5A8:sub_FFF3C5A8
loc_FFF2AD3A:
  ; XREF IN: 0xFFF2AD0D(Code_Near_Jump)
  FFF2AD3A  7EB6              pop     r6
  FFF2AD3C  04872000          bra.a   loc_FFF2CDC3  ; XREF OUT: 0xFFF2CDC3:loc_FFF2CDC3
; --- Chunk 0xFFF2CDC3..0xFFF2CDF0 ---
loc_FFF2CDC3:
  ; XREF IN: 0xFFF2AD3C(Code_Near_Jump)
  FFF2CDC3  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2CDC9  B94D              movu.w  0Ah[r4], r5
  FFF2CDCB  755529            cmp     #29h, r5 ; ')'
  FFF2CDCE  2121              bne.b   loc_FFF2CDEF  ; XREF OUT: 0xFFF2CDEF:loc_FFF2CDEF
  FFF2CDD0  05C4E3FF          bsr.a   sub_FFF2B194  ; XREF OUT: 0xFFF2B194:sub_FFF2B194
  FFF2CDD4  6011              sub     #1, r1
  FFF2CDD6  FB4228340000      mov.l   #byte_3428, r4  ; XREF OUT: 0x00003428:byte_3428
  FFF2CDDC  D341              mov.w   r1, [r4]
  FFF2CDDE  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF2CDE4  F8456C            mov.w   #6Ch, [r4] ; 'l'
  FFF2CDE7  6611              mov.l   #1, r1
  FFF2CDE9  39C4EA            bsr.w   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF2CDEC  381CEA            bra.w   sub_FFF2B808  ; XREF OUT: 0xFFF2B808:sub_FFF2B808
loc_FFF2CDEF:
  ; XREF IN: 0xFFF2CDCE(Code_Near_Jump)
  FFF2CDEF  02                rts
