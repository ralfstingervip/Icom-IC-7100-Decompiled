; ============================================================================
; Function: sub_FFF6505E
; Address:  0xFFF6505E - 0xFFF650D7 (size=121 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF34ADE (sub_FFF34ACC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF71B73 (sub_FFF71B73) [Code_Near_Call]
; ============================================================================

sub_FFF6505E:
  ; XREF IN: 0xFFF34ADE(Code_Near_Call)
  FFF6505E  6E68              pushm   r6-r8
  FFF65060  6040              sub     #4, sp
  FFF65062  6607              mov.l   #0, r7
  FFF65064  EF78              mov.l   r7, r8
  FFF65066  EF16              mov.l   r1, r6
loc_FFF65068:
  ; XREF IN: 0xFFF65083(Code_Near_Jump), 0xFFF650CA(Code_Near_Jump)
  FFF65068  5865              movu.b  [r6], r5
  FFF6506A  6105              cmp     #0, r5
  FFF6506C  2066              beq.b   loc_FFF650D2  ; XREF OUT: 0xFFF650D2:loc_FFF650D2
  FFF6506E  61F8              cmp     #0Fh, r8
  FFF65070  2262              bgeu.b  loc_FFF650D2  ; XREF OUT: 0xFFF650D2:loc_FFF650D2
  FFF65072  EF02              mov.l   sp, r2
  FFF65074  EF61              mov.l   r6, r1
  FFF65076  05FDCA00          bsr.a   sub_FFF71B73  ; XREF OUT: 0xFFF71B73:sub_FFF71B73
  FFF6507A  6121              cmp     #2, r1
  FFF6507C  19                bne.s   loc_FFF65085  ; XREF OUT: 0xFFF65085:loc_FFF65085
  FFF6507D  6226              add     #2, r6
  FFF6507F  6228              add     #2, r8
  FFF65081  6617              mov.l   #1, r7
  FFF65083  2EE5              bra.b   loc_FFF65068  ; XREF OUT: 0xFFF65068:loc_FFF65068
loc_FFF65085:
  ; XREF IN: 0xFFF6507C(Code_Near_Jump)
  FFF65085  6111              cmp     #1, r1
  FFF65087  2146              bne.b   loc_FFF650CD  ; XREF OUT: 0xFFF650CD:loc_FFF650CD
  FFF65089  5865              movu.b  [r6], r5
  FFF6508B  75555C            cmp     #5Ch, r5 ; '\'
  FFF6508E  203E              beq.b   loc_FFF650CC  ; XREF OUT: 0xFFF650CC:loc_FFF650CC
  FFF65090  75552F            cmp     #2Fh, r5 ; '/'
  FFF65093  2039              beq.b   loc_FFF650CC  ; XREF OUT: 0xFFF650CC:loc_FFF650CC
  FFF65095  75553A            cmp     #3Ah, r5 ; ':'
  FFF65098  2034              beq.b   loc_FFF650CC  ; XREF OUT: 0xFFF650CC:loc_FFF650CC
  FFF6509A  75553B            cmp     #3Bh, r5 ; ';'
  FFF6509D  202F              beq.b   loc_FFF650CC  ; XREF OUT: 0xFFF650CC:loc_FFF650CC
  FFF6509F  75552A            cmp     #2Ah, r5 ; '*'
  FFF650A2  202A              beq.b   loc_FFF650CC  ; XREF OUT: 0xFFF650CC:loc_FFF650CC
  FFF650A4  75553F            cmp     #3Fh, r5 ; '?'
  FFF650A7  2025              beq.b   loc_FFF650CC  ; XREF OUT: 0xFFF650CC:loc_FFF650CC
  FFF650A9  755522            cmp     #22h, r5 ; '"'
  FFF650AC  2020              beq.b   loc_FFF650CC  ; XREF OUT: 0xFFF650CC:loc_FFF650CC
  FFF650AE  75553C            cmp     #3Ch, r5 ; '<'
  FFF650B1  201B              beq.b   loc_FFF650CC  ; XREF OUT: 0xFFF650CC:loc_FFF650CC
  FFF650B3  75553E            cmp     #3Eh, r5 ; '>'
  FFF650B6  2016              beq.b   loc_FFF650CC  ; XREF OUT: 0xFFF650CC:loc_FFF650CC
  FFF650B8  75557C            cmp     #7Ch, r5 ; '|'
  FFF650BB  2011              beq.b   loc_FFF650CC  ; XREF OUT: 0xFFF650CC:loc_FFF650CC
  FFF650BD  6107              cmp     #0, r7
  FFF650BF  1F                bne.s   loc_FFF650C6  ; XREF OUT: 0xFFF650C6:loc_FFF650C6
  FFF650C0  755520            cmp     #20h, r5 ; ' '
  FFF650C3  13                beq.s   loc_FFF650C6  ; XREF OUT: 0xFFF650C6:loc_FFF650C6
  FFF650C4  6617              mov.l   #1, r7
loc_FFF650C6:
  ; XREF IN: 0xFFF650BF(Code_Near_Jump), 0xFFF650C3(Code_Near_Jump)
  FFF650C6  6216              add     #1, r6
  FFF650C8  6218              add     #1, r8
  FFF650CA  2E9E              bra.b   loc_FFF65068  ; XREF OUT: 0xFFF65068:loc_FFF65068
loc_FFF650CC:
  ; XREF IN: 0xFFF6508E(Code_Near_Jump), 0xFFF65093(Code_Near_Jump), 0xFFF65098(Code_Near_Jump), 0xFFF6509D(Code_Near_Jump), 0xFFF650A2(Code_Near_Jump), 0xFFF650A7(Code_Near_Jump), 0xFFF650AC(Code_Near_Jump), 0xFFF650B1(Code_Near_Jump), ... (+2)
  FFF650CC  0C                bra.s   loc_FFF650D0  ; XREF OUT: 0xFFF650D0:loc_FFF650D0
loc_FFF650CD:
  ; XREF IN: 0xFFF65087(Code_Near_Jump)
  FFF650CD  6101              cmp     #0, r1
  FFF650CF  13                beq.s   loc_FFF650D2  ; XREF OUT: 0xFFF650D2:loc_FFF650D2
loc_FFF650D0:
  ; XREF IN: 0xFFF650CC(Code_Near_Jump)
  FFF650D0  6607              mov.l   #0, r7
loc_FFF650D2:
  ; XREF IN: 0xFFF6506C(Code_Near_Jump), 0xFFF65070(Code_Near_Jump), 0xFFF650CF(Code_Near_Jump)
  FFF650D2  EF71              mov.l   r7, r1
  FFF650D4  3F6804            rtsd    #10h, r6-r8
