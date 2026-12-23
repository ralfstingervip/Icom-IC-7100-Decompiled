; ============================================================================
; Function: sub_FFF28BE6
; Address:  0xFFF28BE6 - 0xFFF28C7C (size=150 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28E43 (sub_FFF28C7C) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2165E (sub_FFF2165E) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
; ============================================================================

sub_FFF28BE6:
  ; XREF IN: 0xFFF28E43(Code_Near_Call)
  FFF28BE6  FBF202D60000      mov.l   #byte_D602, r15  ; XREF OUT: 0x0000D602:byte_D602
  FFF28BEC  58F2              movu.b  [r15], r2
  FFF28BEE  6102              cmp     #0, r2
  FFF28BF0  3A8B00            beq.w   loc_FFF28C7B  ; XREF OUT: 0xFFF28C7B:loc_FFF28C7B
  FFF28BF3  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF28BF9  F457              btst    #7, [r5].b
  FFF28BFB  2175              bne.b   loc_FFF28C70  ; XREF OUT: 0xFFF28C70:loc_FFF28C70
  FFF28BFD  F456              btst    #6, [r5].b
  FFF28BFF  2171              bne.b   loc_FFF28C70  ; XREF OUT: 0xFFF28C70:loc_FFF28C70
  FFF28C01  FB4243DA0000      mov.l   #byte_DA43, r4  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF28C07  B645              movu.b  18h[r4], r5
  FFF28C09  755564            cmp     #64h, r5 ; 'd'
  FFF28C0C  2206              bgeu.b  loc_FFF28C12  ; XREF OUT: 0xFFF28C12:loc_FFF28C12
  FFF28C0E  6112              cmp     #1, r2
  FFF28C10  216B              bne.b   loc_FFF28C7B  ; XREF OUT: 0xFFF28C7B:loc_FFF28C7B
loc_FFF28C12:
  ; XREF IN: 0xFFF28C0C(Code_Near_Jump)
  FFF28C12  3CC800            mov.b   #0, 18h[r4]
loc_FFF28C15:
  ; XREF IN: 0xFFF28C55(Code_Near_Jump)
  FFF28C15  6212              add     #1, r2
  FFF28C17  C3F2              mov.b   r2, [r15]
  FFF28C19  5B22              movu.b  r2, r2
  FFF28C1B  6122              cmp     #2, r2
  FFF28C1D  200C              beq.b   loc_FFF28C29  ; XREF OUT: 0xFFF28C29:loc_FFF28C29
  FFF28C1F  6132              cmp     #3, r2
  FFF28C21  2014              beq.b   loc_FFF28C35  ; XREF OUT: 0xFFF28C35:loc_FFF28C35
  FFF28C23  6142              cmp     #4, r2
  FFF28C25  201F              beq.b   loc_FFF28C44  ; XREF OUT: 0xFFF28C44:loc_FFF28C44
  FFF28C27  2E30              bra.b   loc_FFF28C57  ; XREF OUT: 0xFFF28C57:loc_FFF28C57
loc_FFF28C29:
  ; XREF IN: 0xFFF28C1D(Code_Near_Jump)
  FFF28C29  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF28C2F  F457              btst    #7, [r5].b
  FFF28C31  2122              bne.b   loc_FFF28C53  ; XREF OUT: 0xFFF28C53:loc_FFF28C53
  FFF28C33  2E24              bra.b   loc_FFF28C57  ; XREF OUT: 0xFFF28C57:loc_FFF28C57
loc_FFF28C35:
  ; XREF IN: 0xFFF28C21(Code_Near_Jump)
  FFF28C35  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF28C3B  593588            movu.b  88h[r3], r5
  FFF28C3E  6105              cmp     #0, r5
  FFF28C40  2013              beq.b   loc_FFF28C53  ; XREF OUT: 0xFFF28C53:loc_FFF28C53
  FFF28C42  2E15              bra.b   loc_FFF28C57  ; XREF OUT: 0xFFF28C57:loc_FFF28C57
loc_FFF28C44:
  ; XREF IN: 0xFFF28C25(Code_Near_Jump)
  FFF28C44  051A8AFF          bsr.a   sub_FFF2165E  ; XREF OUT: 0xFFF2165E:sub_FFF2165E
  FFF28C48  FBF202D60000      mov.l   #byte_D602, r15  ; XREF OUT: 0x0000D602:byte_D602
  FFF28C4E  58F2              movu.b  [r15], r2
  FFF28C50  6101              cmp     #0, r1
  FFF28C52  1D                bne.s   loc_FFF28C57  ; XREF OUT: 0xFFF28C57:loc_FFF28C57
loc_FFF28C53:
  ; XREF IN: 0xFFF28C31(Code_Near_Jump), 0xFFF28C40(Code_Near_Jump)
  FFF28C53  6152              cmp     #5, r2
  FFF28C55  29C0              blt.b   loc_FFF28C15  ; XREF OUT: 0xFFF28C15:loc_FFF28C15
loc_FFF28C57:
  ; XREF IN: 0xFFF28C27(Code_Near_Jump), 0xFFF28C33(Code_Near_Jump), 0xFFF28C42(Code_Near_Jump), 0xFFF28C52(Code_Near_Jump)
  FFF28C57  6611              mov.l   #1, r1
  FFF28C59  6152              cmp     #5, r2
  FFF28C5B  2907              blt.b   loc_FFF28C62  ; XREF OUT: 0xFFF28C62:loc_FFF28C62
  FFF28C5D  F8F400            mov.b   #0, [r15]
  FFF28C60  6641              mov.l   #4, r1
loc_FFF28C62:
  ; XREF IN: 0xFFF28C5B(Code_Near_Jump)
  FFF28C62  FB52C2890000      mov.l   #byte_89C2, r5  ; XREF OUT: 0x000089C2:byte_89C2
  FFF28C68  F457              btst    #7, [r5].b
  FFF28C6A  19                bne.s   loc_FFF28C73  ; XREF OUT: 0xFFF28C73:loc_FFF28C73
  FFF28C6B  0565CFFD          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF28C6F  0C                bra.s   loc_FFF28C73  ; XREF OUT: 0xFFF28C73:loc_FFF28C73
loc_FFF28C70:
  ; XREF IN: 0xFFF28BFB(Code_Near_Jump), 0xFFF28BFF(Code_Near_Jump)
  FFF28C70  F8F400            mov.b   #0, [r15]
loc_FFF28C73:
  ; XREF IN: 0xFFF28C6A(Code_Near_Jump), 0xFFF28C6F(Code_Near_Jump)
  FFF28C73  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF28C79  F054              bset    #4, [r5].b
loc_FFF28C7B:
  ; XREF IN: 0xFFF28BF0(Code_Near_Jump), 0xFFF28C10(Code_Near_Jump)
  FFF28C7B  02                rts
