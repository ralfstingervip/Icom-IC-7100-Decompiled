; ============================================================================
; Function: sub_FFF1C9EF
; Address:  0xFFF1C9EF - 0xFFF1CB1B (size=300 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B629 (sub_FFF1B612) [Code_Near_Call]
; ============================================================================

sub_FFF1C9EF:
  ; XREF IN: 0xFFF1B629(Code_Near_Call)
  FFF1C9EF  FB3E000008        mov.l   #SYSTEM_BASE, r3  ; XREF OUT: 0x00080000:SYSTEM_BASE
  FFF1C9F4  5E350D1C          movu.w  381Ah[r3], r5
  FFF1C9F8  7725FFF000        and     #0F0FFh, r5
  FFF1C9FD  DB350D1C          mov.w   r5, 381Ah[r3]
  FFF1CA01  5E350D1C          movu.w  381Ah[r3], r5
  FFF1CA05  7725F0FF00        and     #0FFF0h, r5
  FFF1CA0A  DB350D1C          mov.w   r5, 381Ah[r3]
  FFF1CA0E  5E350918          movu.w  3012h[r3], r5
  FFF1CA12  78F5              bset    #0Fh, r5
  FFF1CA14  DB350918          mov.w   r5, 3012h[r3]
  FFF1CA18  5E350918          movu.w  3012h[r3], r5
  FFF1CA1C  7895              bset    #9, r5
  FFF1CA1E  DB350918          mov.w   r5, 3012h[r3]
  FFF1CA22  5E350918          movu.w  3012h[r3], r5
  FFF1CA26  7885              bset    #8, r5
  FFF1CA28  DB350918          mov.w   r5, 3012h[r3]
  FFF1CA2C  5E350918          movu.w  3012h[r3], r5
  FFF1CA30  7A35              bclr    #3, r5
  FFF1CA32  DB350918          mov.w   r5, 3012h[r3]
  FFF1CA36  5E350918          movu.w  3012h[r3], r5
  FFF1CA3A  7805              bset    #0, r5
  FFF1CA3C  DB350918          mov.w   r5, 3012h[r3]
  FFF1CA40  EE35050C          mov.l   3014h[r3], r5
  FFF1CA44  7425FFFFFFE0      and     #-1F000001h, r5
  FFF1CA4A  7995              bset    #19h, r5
  FFF1CA4C  EB35050C          mov.l   r5, 3014h[r3]
  FFF1CA50  EE34050C          mov.l   3014h[r3], r4
  FFF1CA54  7724FFFFE0        and     #-1F0001h, r4
  FFF1CA59  7914              bset    #11h, r4
  FFF1CA5B  EB34050C          mov.l   r4, 3014h[r3]
  FFF1CA5F  EE35050C          mov.l   3014h[r3], r5
  FFF1CA63  7625FFF8          and     #-701h, r5
  FFF1CA67  7895              bset    #9, r5
  FFF1CA69  EB35050C          mov.l   r5, 3014h[r3]
  FFF1CA6D  EE35050C          mov.l   3014h[r3], r5
  FFF1CA71  7525F8            and     #-8, r5
  FFF1CA74  7815              bset    #1, r5
  FFF1CA76  EB35050C          mov.l   r5, 3014h[r3]
  FFF1CA7A  EE35060C          mov.l   3018h[r3], r5
  FFF1CA7E  7425FFFFFF8F      and     #-70000001h, r5
  FFF1CA84  EB35060C          mov.l   r5, 3018h[r3]
  FFF1CA88  EE35060C          mov.l   3018h[r3], r5
  FFF1CA8C  7425FFFFFFF8      and     #-7000001h, r5
  FFF1CA92  7985              bset    #18h, r5
  FFF1CA94  EB35060C          mov.l   r5, 3018h[r3]
  FFF1CA98  EE35060C          mov.l   3018h[r3], r5
  FFF1CA9C  7725FFFF8F        and     #-700001h, r5
  FFF1CAA1  7945              bset    #14h, r5
  FFF1CAA3  EB35060C          mov.l   r5, 3018h[r3]
  FFF1CAA7  EE35060C          mov.l   3018h[r3], r5
  FFF1CAAB  7725FFFFF8        and     #-70001h, r5
  FFF1CAB0  7905              bset    #10h, r5
  FFF1CAB2  EB35060C          mov.l   r5, 3018h[r3]
  FFF1CAB6  EE34060C          mov.l   3018h[r3], r4
  FFF1CABA  7624FFF8          and     #-701h, r4
  FFF1CABE  7884              bset    #8, r4
  FFF1CAC0  EB34060C          mov.l   r4, 3018h[r3]
  FFF1CAC4  EE34060C          mov.l   3018h[r3], r4
  FFF1CAC8  75248F            and     #-71h, r4
  FFF1CACB  7844              bset    #4, r4
  FFF1CACD  EB34060C          mov.l   r4, 3018h[r3]
  FFF1CAD1  EE35060C          mov.l   3018h[r3], r5
  FFF1CAD5  7525F8            and     #-8, r5
  FFF1CAD8  EB35060C          mov.l   r5, 3018h[r3]
  FFF1CADC  5E35091C          movu.w  3812h[r3], r5
  FFF1CAE0  7A85              bclr    #8, r5
  FFF1CAE2  DB35091C          mov.w   r5, 3812h[r3]
  FFF1CAE6  5E35091C          movu.w  3812h[r3], r5
  FFF1CAEA  7725CFFF00        and     #0FFCFh, r5
  FFF1CAEF  DB35091C          mov.w   r5, 3812h[r3]
  FFF1CAF3  5E35091C          movu.w  3812h[r3], r5
  FFF1CAF7  7805              bset    #0, r5
  FFF1CAF9  DB35091C          mov.w   r5, 3812h[r3]
  FFF1CAFD  FB5E00C108        mov.l   #byte_8C100, r5  ; XREF OUT: 0x0008C100:byte_8C100
  FFF1CB02  F051              bset    #1, [r5].b
  FFF1CB04  3C5303            mov.b   #3, 3[r5]
  FFF1CB07  3C54FF            mov.b   #-1, 4[r5]
  FFF1CB0A  F15405            bset    #4, 5[r5].b
  FFF1CB0D  F15605            bset    #6, 5[r5].b
  FFF1CB10  FA340AC0FF        mov.b   #-1, 0C00Ah[r3]
  FFF1CB15  F93903035A        mov.w   #5A03h, 6[r3]
  FFF1CB1A  02                rts
