; ============================================================================
; Function: sub_FFF29A8D
; Address:  0xFFF29A8D - 0xFFF29B19 (size=140 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2A5D2 (sub_FFF2A5A1) [Code_Near_Call]
;   <- 0xFFF3FAB0 (sub_FFF3F9EA) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF29B69 (sub_FFF29B69) [Code_Near_Call]
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
;   -> 0xFFF29C03 (sub_FFF29C03) [Code_Near_Call]
; ============================================================================

sub_FFF29A8D:
  ; XREF IN: 0xFFF2A5D2(Code_Near_Call), 0xFFF3FAB0(Code_Near_Call)
  FFF29A8D  6E6A              pushm   r6-r10
  FFF29A8F  5B26              movu.b  r2, r6
  FFF29A91  EF17              mov.l   r1, r7
  FFF29A93  39D600            bsr.w   sub_FFF29B69  ; XREF OUT: 0xFFF29B69:sub_FFF29B69
  FFF29A96  6266              add     #6, r6
  FFF29A98  751150            mul     #50h, r1 ; 'P'
  FFF29A9B  6C36              shll    #3, r6
  FFF29A9D  FB42D451F8FF      mov.l   #unk_FFF851D4, r4  ; XREF OUT: 0xFFF851D4:unk_FFF851D4
  FFF29AA3  4B61              add     r6, r1
  FFF29AA5  4B14              add     r1, r4
  FFF29AA7  EC48              mov.l   [r4], r8
  FFF29AA9  594A04            movu.b  4[r4], r10
  FFF29AAC  EF81              mov.l   r8, r1
  FFF29AAE  05275A01          bsr.a   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF29AB2  395101            bsr.w   sub_FFF29C03  ; XREF OUT: 0xFFF29C03:sub_FFF29C03
  FFF29AB5  EF19              mov.l   r1, r9
  FFF29AB7  FB22BAC1F9FF      mov.l   #(aScanEdge+11h), r2; ""  ; XREF OUT: 0xFFF9C1BA
  FFF29ABD  754359            mov.l   #59h, r3 ; 'Y'
  FFF29AC0  EF71              mov.l   r7, r1
  FFF29AC2  FD84A6            shlr    #4, r10, r6
  FFF29AC5  64FA              and     #0Fh, r10
  FFF29AC7  7F8F              smovf
  FFF29AC9  717525            add     #25h, r7, r5 ; '%'
  FFF29ACC  E358              mov.l   r8, [r5]
  FFF29ACE  717501            add     #1, r7, r5
  FFF29AD1  E358              mov.l   r8, [r5]
  FFF29AD3  597429            movu.b  29h[r7], r4
  FFF29AD6  64F6              and     #0Fh, r6
  FFF29AD8  64F4              and     #0Fh, r4
  FFF29ADA  6C46              shll    #4, r6
  FFF29ADC  5764              or      r6, r4
  FFF29ADE  C77429            mov.b   r4, 29h[r7]
  FFF29AE1  FD8445            shlr    #4, r4, r5
  FFF29AE4  B17C              movu.b  5[r7], r4
  FFF29AE6  64F5              and     #0Fh, r5
  FFF29AE8  64F4              and     #0Fh, r4
  FFF29AEA  6C45              shll    #4, r5
  FFF29AEC  5754              or      r5, r4
  FFF29AEE  817C              mov.b   r4, 5[r7]
  FFF29AF0  597429            movu.b  29h[r7], r4
  FFF29AF3  64FA              and     #0Fh, r10
  FFF29AF5  7624F000          and     #0F0h, r4
  FFF29AF9  FF554A            or      r4, r10, r5
  FFF29AFC  C77529            mov.b   r5, 29h[r7]
  FFF29AFF  B17C              movu.b  5[r7], r4
  FFF29B01  64F5              and     #0Fh, r5
  FFF29B03  7624F000          and     #0F0h, r4
  FFF29B07  64F5              and     #0Fh, r5
  FFF29B09  5754              or      r5, r4
  FFF29B0B  817C              mov.b   r4, 5[r7]
  FFF29B0D  71752F            add     #2Fh, r7, r5 ; '/'
  FFF29B10  62B7              add     #0Bh, r7
  FFF29B12  E359              mov.l   r9, [r5]
  FFF29B14  E379              mov.l   r9, [r7]
  FFF29B16  3F6A05            rtsd    #14h, r6-r10
