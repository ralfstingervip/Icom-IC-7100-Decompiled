; ============================================================================
; Function: sub_FFF40C00
; Address:  0xFFF40C00 - 0xFFF40CBF (size=191 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40BE9 (sub_FFF40B62) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF40B48 (sub_FFF40B48) [Code_Near_Call]
; ============================================================================

sub_FFF40C00:
  ; XREF IN: 0xFFF40BE9(Code_Near_Call)
  FFF40C00  7EA6              push.l  r6
  FFF40C02  FBF2340A0000      mov.l   #byte_A34, r15  ; XREF OUT: 0x00000A34:byte_A34
  FFF40C08  59F261            movu.b  61h[r15], r2
  FFF40C0B  DDF444            mov.w   88h[r15], r4
  FFF40C0E  DF16              mov.w   r1, r6
  FFF40C10  EF41              mov.l   r4, r1
  FFF40C12  FD74C207          tst     #7, r2
  FFF40C16  213E              bne.b   loc_FFF40C54  ; XREF OUT: 0xFFF40C54:loc_FFF40C54
  FFF40C18  EF25              mov.l   r2, r5
  FFF40C1A  75257F            and     #7Fh, r5
  FFF40C1D  6A35              shar    #3, r5
  FFF40C1F  5B55              movu.b  r5, r5
  FFF40C21  FDC153            shll    #1, r5, r3
  FFF40C24  EDF521            mov.l   84h[r15], r5
  FFF40C27  4BF3              add     r15, r3
  FFF40C29  06413531          sub     62h[r3].w, r5
  FFF40C2D  FC0F64            abs     r6, r4
  FFF40C30  DF44              mov.w   r4, r4
  FFF40C32  4B45              add     r4, r5
  FFF40C34  E7F521            mov.l   r5, 84h[r15]
  FFF40C37  FD7855FF7F        min     #7FFFh, r5
  FFF40C3C  DF55              mov.w   r5, r5
  FFF40C3E  FD74850C          div     #0Ch, r5
  FFF40C42  DF55              mov.w   r5, r5
  FFF40C44  4315              sub     r1, r5
  FFF40C46  FD748510          div     #10h, r5
  FFF40C4A  4B51              add     r5, r1
  FFF40C4C  D73431            mov.w   r4, 62h[r3]
  FFF40C4F  DF14              mov.w   r1, r4
  FFF40C51  D7F144            mov.w   r1, 88h[r15]
loc_FFF40C54:
  ; XREF IN: 0xFFF40C16(Code_Near_Jump)
  FFF40C54  6212              add     #1, r2
  FFF40C56  C7F261            mov.b   r2, 61h[r15]
  FFF40C59  4746              cmp     r4, r6
  FFF40C5B  2908              blt.b   loc_FFF40C63  ; XREF OUT: 0xFFF40C63:loc_FFF40C63
  FFF40C5D  F9F4BC01          mov.b   #1, 0BCh[r15]
  FFF40C61  2E0C              bra.b   loc_FFF40C6D  ; XREF OUT: 0xFFF40C6D:loc_FFF40C6D
loc_FFF40C63:
  ; XREF IN: 0xFFF40C5B(Code_Near_Jump)
  FFF40C63  7E14              neg     r4
  FFF40C65  4746              cmp     r4, r6
  FFF40C67  2806              bge.b   loc_FFF40C6D  ; XREF OUT: 0xFFF40C6D:loc_FFF40C6D
  FFF40C69  F9F4BC00          mov.b   #0, 0BCh[r15]
loc_FFF40C6D:
  ; XREF IN: 0xFFF40C61(Code_Near_Jump), 0xFFF40C67(Code_Near_Jump)
  FFF40C6D  59F5BE            movu.b  0BEh[r15], r5
  FFF40C70  59F4BC            movu.b  0BCh[r15], r4
  FFF40C73  6105              cmp     #0, r5
  FFF40C75  15                beq.s   loc_FFF40C7A  ; XREF OUT: 0xFFF40C7A:loc_FFF40C7A
  FFF40C76  7E04              not     r4
  FFF40C78  6414              and     #1, r4
loc_FFF40C7A:
  ; XREF IN: 0xFFF40C75(Code_Near_Jump)
  FFF40C7A  59F5C4            movu.b  0C4h[r15], r5
  FFF40C7D  C7F4BD            mov.b   r4, 0BDh[r15]
  FFF40C80  6015              sub     #1, r5
  FFF40C82  C7F5C4            mov.b   r5, 0C4h[r15]
  FFF40C85  59F5C3            movu.b  0C3h[r15], r5
  FFF40C88  6105              cmp     #0, r5
  FFF40C8A  2B09              ble.b   loc_FFF40C93  ; XREF OUT: 0xFFF40C93:loc_FFF40C93
  FFF40C8C  6015              sub     #1, r5
  FFF40C8E  C7F5C3            mov.b   r5, 0C3h[r15]
  FFF40C91  2E1B              bra.b   loc_FFF40CAC  ; XREF OUT: 0xFFF40CAC:loc_FFF40CAC
loc_FFF40C93:
  ; XREF IN: 0xFFF40C8A(Code_Near_Jump)
  FFF40C93  45F4C2            cmp     0C2h[r15], r4
  FFF40C96  2016              beq.b   loc_FFF40CAC  ; XREF OUT: 0xFFF40CAC:loc_FFF40CAC
  FFF40C98  F9F4C304          mov.b   #4, 0C3h[r15]
  FFF40C9C  F9F4C418          mov.b   #18h, 0C4h[r15]
  FFF40CA0  39A8FE            bsr.w   sub_FFF40B48  ; XREF OUT: 0xFFF40B48:sub_FFF40B48
  FFF40CA3  FBF2340A0000      mov.l   #byte_A34, r15  ; XREF OUT: 0x00000A34:byte_A34
  FFF40CA9  59F4BD            movu.b  0BDh[r15], r4
loc_FFF40CAC:
  ; XREF IN: 0xFFF40C91(Code_Near_Jump), 0xFFF40C96(Code_Near_Jump)
  FFF40CAC  59F5C4            movu.b  0C4h[r15], r5
  FFF40CAF  C7F4C2            mov.b   r4, 0C2h[r15]
  FFF40CB2  6105              cmp     #0, r5
  FFF40CB4  18                bne.s   loc_FFF40CBC  ; XREF OUT: 0xFFF40CBC:loc_FFF40CBC
  FFF40CB5  F9F4C410          mov.b   #10h, 0C4h[r15]
  FFF40CB9  398FFE            bsr.w   sub_FFF40B48  ; XREF OUT: 0xFFF40B48:sub_FFF40B48
loc_FFF40CBC:
  ; XREF IN: 0xFFF40CB4(Code_Near_Jump)
  FFF40CBC  3F6601            rtsd    #4, r6-r6
