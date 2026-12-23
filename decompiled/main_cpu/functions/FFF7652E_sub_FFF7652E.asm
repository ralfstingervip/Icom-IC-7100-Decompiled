; ============================================================================
; Function: sub_FFF7652E
; Address:  0xFFF7652E - 0xFFF76584 (size=86 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF766D0 (sub_FFF76584) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F83B: " .$%'-_@~`!(){}^#&"
; ============================================================================

sub_FFF7652E:
  ; XREF IN: 0xFFF766D0(Code_Near_Call)
  FFF7652E  FF2F12            add     r1, r2, r15
  FFF76531  2E47              bra.b   loc_FFF76578  ; XREF OUT: 0xFFF76578:loc_FFF76578
loc_FFF76533:
  ; XREF IN: 0xFFF7657A(Code_Near_Jump)
  FFF76533  5814              movu.b  [r1], r4
  FFF76535  755480            cmp     #-80h, r4
  FFF76538  283E              bge.b   loc_FFF76576  ; XREF OUT: 0xFFF76576:loc_FFF76576
  FFF7653A  755430            cmp     #30h, r4 ; '0'
  FFF7653D  2907              blt.b   loc_FFF76544  ; XREF OUT: 0xFFF76544:loc_FFF76544
  FFF7653F  755439            cmp     #39h, r4 ; '9'
  FFF76542  2B34              ble.b   loc_FFF76576  ; XREF OUT: 0xFFF76576:loc_FFF76576
loc_FFF76544:
  ; XREF IN: 0xFFF7653D(Code_Near_Jump)
  FFF76544  755441            cmp     #41h, r4 ; 'A'
  FFF76547  2907              blt.b   loc_FFF7654E  ; XREF OUT: 0xFFF7654E:loc_FFF7654E
  FFF76549  75545A            cmp     #5Ah, r4 ; 'Z'
  FFF7654C  2B2A              ble.b   loc_FFF76576  ; XREF OUT: 0xFFF76576:loc_FFF76576
loc_FFF7654E:
  ; XREF IN: 0xFFF76547(Code_Near_Jump)
  FFF7654E  755461            cmp     #61h, r4 ; 'a'
  FFF76551  290E              blt.b   loc_FFF7655F  ; XREF OUT: 0xFFF7655F:loc_FFF7655F
  FFF76553  75547A            cmp     #7Ah, r4 ; 'z'
  FFF76556  2A09              bgt.b   loc_FFF7655F  ; XREF OUT: 0xFFF7655F:loc_FFF7655F
  FFF76558  7145E0            add     #-20h, r4, r5
  FFF7655B  C315              mov.b   r5, [r1]
  FFF7655D  2E19              bra.b   loc_FFF76576  ; XREF OUT: 0xFFF76576:loc_FFF76576
loc_FFF7655F:
  ; XREF IN: 0xFFF76551(Code_Near_Jump), 0xFFF76556(Code_Near_Jump)
  FFF7655F  FB323BF8F9FF      mov.l   #asc_FFF9F83B, r3; " .$%'-_@~`!(){}^#&"  ; XREF OUT: 0xFFF9F83B:asc_FFF9F83B
  FFF76565  08                bra.s   loc_FFF7656D  ; XREF OUT: 0xFFF7656D:loc_FFF7656D
loc_FFF76566:
  ; XREF IN: 0xFFF76571(Code_Near_Jump)
  FFF76566  CF44              mov.b   r4, r4
  FFF76568  4745              cmp     r4, r5
  FFF7656A  11                beq.s   loc_FFF76573  ; XREF OUT: 0xFFF76573:loc_FFF76573
  FFF7656B  6213              add     #1, r3
loc_FFF7656D:
  ; XREF IN: 0xFFF76565(Code_Near_Jump)
  FFF7656D  CC35              mov.b   [r3], r5
  FFF7656F  6105              cmp     #0, r5
  FFF76571  21F5              bne.b   loc_FFF76566  ; XREF OUT: 0xFFF76566:loc_FFF76566
loc_FFF76573:
  ; XREF IN: 0xFFF7656A(Code_Near_Jump)
  FFF76573  6103              cmp     #0, r3
  FFF76575  12                beq.s   loc_FFF7657F  ; XREF OUT: 0xFFF7657F:loc_FFF7657F
loc_FFF76576:
  ; XREF IN: 0xFFF76538(Code_Near_Jump), 0xFFF76542(Code_Near_Jump), 0xFFF7654C(Code_Near_Jump), 0xFFF7655D(Code_Near_Jump)
  FFF76576  6211              add     #1, r1
loc_FFF76578:
  ; XREF IN: 0xFFF76531(Code_Near_Jump)
  FFF76578  47F1              cmp     r15, r1
  FFF7657A  23B9              bltu.b  loc_FFF76533  ; XREF OUT: 0xFFF76533:loc_FFF76533
  FFF7657C  6601              mov.l   #0, r1
  FFF7657E  02                rts
loc_FFF7657F:
  ; XREF IN: 0xFFF76575(Code_Near_Jump)
  FFF7657F  FB1AEAB9          mov.l   #-4616h, r1
  FFF76583  02                rts
