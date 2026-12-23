; ============================================================================
; Function: sub_24034
; Address:  0x00024034 - 0x00024059 (size=37 bytes, chunks=1)
; ============================================================================

sub_24034:
  00024034  7C000F54          sub     #0Fh, T0, T1
  00024038  5C05              sfts    AC0, T1
  0002403A  045014            bcc     loc_24051, AC0 >= #0  ; XREF OUT: 0x00024051:loc_24051
  0002403D  ED120898          mov     dbl(mmap(@AC0H)), AC0  ; XREF OUT: 0x00000012:MMR_AC0H
  00024041  7AFFFF0A          mov     #-1 << #16, AC0
  00024045  3501              || neg AC0, AC1
  00024047  2810              and     AC1, AC0
  00024049  ED120898          mov     dbl(mmap(@AC0H)), AC0  ; XREF OUT: 0x00000012:MMR_AC0H
  0002404D  3400              neg     AC0
  0002404F  4A06              b       locret_24057  ; XREF OUT: 0x00024057:locret_24057
loc_24051:
  ; XREF IN: 0x0002403A(Code_Near_Jump)
  00024051  7AFFFF1A          mov     #-1 << #16, AC1
  00024055  2810              and     AC1, AC0
locret_24057:
  ; XREF IN: 0x0002404F(Code_Near_Jump)
  00024057  4804              ret
