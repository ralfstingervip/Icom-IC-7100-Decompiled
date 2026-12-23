; ============================================================================
; Function: sub_FFF2CA39
; Address:  0xFFF2CA39 - 0xFFF2CAB4 (size=123 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2C381 (sub_FFF2C2D2) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AD69 (sub_FFF1AD69) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
; ============================================================================

sub_FFF2CA39:
  ; XREF IN: 0xFFF2C381(Code_Near_Call)
  FFF2CA39  6E6C              pushm   r6-r12
  FFF2CA3B  5B14              movu.b  r1, r4
  FFF2CA3D  FB82485BF8FF      mov.l   #unk_FFF85B48, r8  ; XREF OUT: 0xFFF85B48:unk_FFF85B48
  FFF2CA43  FDC345            shll    #3, r4, r5
  FFF2CA46  4B58              add     r5, r8
  FFF2CA48  FBA256B10000      mov.l   #byte_B156, r10  ; XREF OUT: 0x0000B156:byte_B156
  FFF2CA4E  4B4A              add     r4, r10
  FFF2CA50  5884              movu.b  [r8], r4
  FFF2CA52  5886              movu.b  [r8], r6
  FFF2CA54  EF37              mov.l   r3, r7
  FFF2CA56  6601              mov.l   #0, r1
  FFF2CA58  58A3              movu.b  [r10], r3
  FFF2CA5A  EF1F              mov.l   r1, r15
  FFF2CA5C  EF1C              mov.l   r1, r12
  FFF2CA5E  6016              sub     #1, r6
  FFF2CA60  ED8B01            mov.l   4[r8], r11
  FFF2CA63  EF29              mov.l   r2, r9
loc_FFF2CA65:
  ; XREF IN: 0xFFF2CA74(Code_Near_Jump)
  FFF2CA65  FF251B            add     r1, r11, r5
  FFF2CA68  4453              cmp     [r5], r3
  FFF2CA6A  1C                bne.s   loc_FFF2CA6E  ; XREF OUT: 0xFFF2CA6E:loc_FFF2CA6E
  FFF2CA6B  EF1F              mov.l   r1, r15
  FFF2CA6D  09                bra.s   loc_FFF2CA76  ; XREF OUT: 0xFFF2CA76:loc_FFF2CA76
loc_FFF2CA6E:
  ; XREF IN: 0xFFF2CA6A(Code_Near_Jump)
  FFF2CA6E  6211              add     #1, r1
  FFF2CA70  5B11              movu.b  r1, r1
  FFF2CA72  4741              cmp     r4, r1
  FFF2CA74  29F1              blt.b   loc_FFF2CA65  ; XREF OUT: 0xFFF2CA65:loc_FFF2CA65
loc_FFF2CA76:
  ; XREF IN: 0xFFF2CA6D(Code_Near_Jump)
  FFF2CA76  5B77              movu.b  r7, r7
  FFF2CA78  2E12              bra.b   loc_FFF2CA8A  ; XREF OUT: 0xFFF2CA8A:loc_FFF2CA8A
loc_FFF2CA7A:
  ; XREF IN: 0xFFF2CA8E(Code_Near_Jump)
  FFF2CA7A  6602              mov.l   #0, r2
  FFF2CA7C  5BF1              movu.b  r15, r1
  FFF2CA7E  5B63              movu.b  r6, r3
  FFF2CA80  EF74              mov.l   r7, r4
  FFF2CA82  05E7E2FE          bsr.a   sub_FFF1AD69  ; XREF OUT: 0xFFF1AD69:sub_FFF1AD69
  FFF2CA86  EF1F              mov.l   r1, r15
  FFF2CA88  6019              sub     #1, r9
loc_FFF2CA8A:
  ; XREF IN: 0xFFF2CA78(Code_Near_Jump)
  FFF2CA8A  5B99              movu.b  r9, r9
  FFF2CA8C  6109              cmp     #0, r9
  FFF2CA8E  21EC              bne.b   loc_FFF2CA7A  ; XREF OUT: 0xFFF2CA7A:loc_FFF2CA7A
  FFF2CA90  ED8501            mov.l   4[r8], r5
  FFF2CA93  5BFF              movu.b  r15, r15
  FFF2CA95  4BF5              add     r15, r5
  FFF2CA97  5854              movu.b  [r5], r4
  FFF2CA99  44A4              cmp     [r10], r4
  FFF2CA9B  2014              beq.b   loc_FFF2CAAF  ; XREF OUT: 0xFFF2CAAF:loc_FFF2CAAF
  FFF2CA9D  C3A4              mov.b   r4, [r10]
  FFF2CA9F  6601              mov.l   #0, r1
  FFF2CAA1  05B8BCFF          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF2CAA5  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2CAAB  F054              bset    #4, [r5].b
  FFF2CAAD  661C              mov.l   #1, r12
loc_FFF2CAAF:
  ; XREF IN: 0xFFF2CA9B(Code_Near_Jump)
  FFF2CAAF  5BC1              movu.b  r12, r1
  FFF2CAB1  3F6C07            rtsd    #1Ch, r6-r12
