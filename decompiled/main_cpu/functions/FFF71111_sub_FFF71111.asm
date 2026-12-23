; ============================================================================
; Function: sub_FFF71111
; Address:  0xFFF71111 - 0xFFF71164 (size=83 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF709B5 (sub_FFF70974) [Code_Near_Call]
;   <- 0xFFF70B77 (sub_FFF70B3A) [Code_Near_Call]
;   <- 0xFFF70BE8 (sub_FFF70B3A) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF703EC (sub_FFF703EC) [Code_Near_Call]
;   -> 0xFFF702E6 (sub_FFF702E6) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF71111:
  ; XREF IN: 0xFFF709B5(Code_Near_Call), 0xFFF70B77(Code_Near_Call), 0xFFF70BE8(Code_Near_Call)
  FFF71111  6E67              pushm   r6-r7
  FFF71113  EF17              mov.l   r1, r7
  FFF71115  754440            mov.l   #40h, r4 ; '@'
  FFF71118  6653              mov.l   #5, r3
  FFF7111A  6602              mov.l   #0, r2
  FFF7111C  75417A            mov.l   #7Ah, r1 ; 'z'
  FFF7111F  05CDF2FF          bsr.a   sub_FFF703EC  ; XREF OUT: 0xFFF703EC:sub_FFF703EC
  FFF71123  711600            add     #0, r1, r6
  FFF71126  292F              blt.b   loc_FFF71155  ; XREF OUT: 0xFFF71155:loc_FFF71155
  FFF71128  FB42AB2B0100      mov.l   #byte_12BAB, r4  ; XREF OUT: 0x00012BAB:byte_12BAB
  FFF7112E  5845              movu.b  [r4], r5
  FFF71130  6105              cmp     #0, r5
  FFF71132  211D              bne.b   loc_FFF7114F  ; XREF OUT: 0xFFF7114F:loc_FFF7114F
  FFF71134  B04D              movu.b  1[r4], r5
  FFF71136  76258000          and     #80h, r5
  FFF7113A  755580            cmp     #-80h, r5
  FFF7113D  2112              bne.b   loc_FFF7114F  ; XREF OUT: 0xFFF7114F:loc_FFF7114F
  FFF7113F  714201            add     #1, r4, r2
  FFF71142  6643              mov.l   #4, r3
  FFF71144  EF71              mov.l   r7, r1
  FFF71146  05A0F1FF          bsr.a   sub_FFF702E6  ; XREF OUT: 0xFFF702E6:sub_FFF702E6
  FFF7114A  6601              mov.l   #0, r1
  FFF7114C  3F6702            rtsd    #8, r6-r7
loc_FFF7114F:
  ; XREF IN: 0xFFF71132(Code_Near_Jump), 0xFFF7113D(Code_Near_Jump)
  FFF7114F  FB16F9            mov.l   #-7, r1
  FFF71152  3F6702            rtsd    #8, r6-r7
loc_FFF71155:
  ; XREF IN: 0xFFF71126(Code_Near_Jump)
  FFF71155  FB1200E941C0      mov.l   #-3FBE1700h, r1
  FFF7115B  05EAF0FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF7115F  EF61              mov.l   r6, r1
  FFF71161  3F6702            rtsd    #8, r6-r7
