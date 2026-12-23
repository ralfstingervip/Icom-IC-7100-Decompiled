; ============================================================================
; Function: sub_FFF6DCEC
; Address:  0xFFF6DCEC - 0xFFF6DD47 (size=91 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6D9B3 (sub_FFF6D983) [Code_Near_Call]
; ============================================================================

sub_FFF6DCEC:
  ; XREF IN: 0xFFF6D9B3(Code_Near_Call)
  FFF6DCEC  7EA6              push.l  r6
  FFF6DCEE  FBF27C260100      mov.l   #byte_1267C, r15  ; XREF OUT: 0x0001267C:byte_1267C
  FFF6DCF4  58F5              movu.b  [r15], r5
  FFF6DCF6  EF56              mov.l   r5, r6
  FFF6DCF8  61A5              cmp     #0Ah, r5
  FFF6DCFA  2304              bltu.b  loc_FFF6DCFE  ; XREF OUT: 0xFFF6DCFE:loc_FFF6DCFE
  FFF6DCFC  6606              mov.l   #0, r6
loc_FFF6DCFE:
  ; XREF IN: 0xFFF6DCFA(Code_Near_Jump)
  FFF6DCFE  5B66              movu.b  r6, r6
  FFF6DD00  EF65              mov.l   r6, r5
  FFF6DD02  FB124A210100      mov.l   #byte_1214A, r1  ; XREF OUT: 0x0001214A:byte_1214A
  FFF6DD08  76158500          mul     #85h, r5
  FFF6DD0C  4B51              add     r5, r1
  FFF6DD0E  FB22BE200100      mov.l   #byte_120BE, r2  ; XREF OUT: 0x000120BE:byte_120BE
  FFF6DD14  754385            mov.l   #-7Bh, r3
  FFF6DD17  7F8F              smovf
  FFF6DD19  6216              add     #1, r6
  FFF6DD1B  5B66              movu.b  r6, r6
  FFF6DD1D  61A6              cmp     #0Ah, r6
  FFF6DD1F  2304              bltu.b  loc_FFF6DD23  ; XREF OUT: 0xFFF6DD23:loc_FFF6DD23
  FFF6DD21  6606              mov.l   #0, r6
loc_FFF6DD23:
  ; XREF IN: 0xFFF6DD1F(Code_Near_Jump)
  FFF6DD23  FB227D260100      mov.l   #byte_1267D, r2  ; XREF OUT: 0x0001267D:byte_1267D
  FFF6DD29  5824              movu.b  [r2], r4
  FFF6DD2B  4746              cmp     r4, r6
  FFF6DD2D  210F              bne.b   loc_FFF6DD3C  ; XREF OUT: 0xFFF6DD3C:loc_FFF6DD3C
  FFF6DD2F  6214              add     #1, r4
  FFF6DD31  C324              mov.b   r4, [r2]
  FFF6DD33  5B44              movu.b  r4, r4
  FFF6DD35  61A4              cmp     #0Ah, r4
  FFF6DD37  2305              bltu.b  loc_FFF6DD3C  ; XREF OUT: 0xFFF6DD3C:loc_FFF6DD3C
  FFF6DD39  F82400            mov.b   #0, [r2]
loc_FFF6DD3C:
  ; XREF IN: 0xFFF6DD2D(Code_Near_Jump), 0xFFF6DD37(Code_Near_Jump)
  FFF6DD3C  FBF27C260100      mov.l   #byte_1267C, r15  ; XREF OUT: 0x0001267C:byte_1267C
  FFF6DD42  C3F6              mov.b   r6, [r15]
  FFF6DD44  3F6601            rtsd    #4, r6-r6
