; ============================================================================
; Function: sub_FFF70974
; Address:  0xFFF70974 - 0xFFF70A69 (size=245 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF70F60 (sub_FFF70EF6) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF703EC (sub_FFF703EC) [Code_Near_Call]
;   -> 0xFFF71111 (sub_FFF71111) [Code_Near_Call]
;   -> 0xFFF70372 (sub_FFF70372) [Code_Near_Call]
;   -> 0xFFF71066 (sub_FFF71066) [Code_Near_Call]
;   -> 0xFFF70FBB (sub_FFF70FBB) [Code_Near_Call]
;   -> 0xFFF70A69 (sub_FFF70A69) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF70974:
  ; XREF IN: 0xFFF70F60(Code_Near_Call)
  FFF70974  6E68              pushm   r6-r8
  FFF70976  754440            mov.l   #40h, r4 ; '@'
  FFF70979  5B18              movu.b  r1, r8
  FFF7097B  6613              mov.l   #1, r3
  FFF7097D  6602              mov.l   #0, r2
  FFF7097F  EF41              mov.l   r4, r1
  FFF70981  056BFAFF          bsr.a   sub_FFF703EC  ; XREF OUT: 0xFFF703EC:sub_FFF703EC
  FFF70985  711600            add     #0, r1, r6
  FFF70988  280B              bge.b   loc_FFF70993  ; XREF OUT: 0xFFF70993:loc_FFF70993
  FFF7098A  FB12007980C0      mov.l   #-3F7F8700h, r1
  FFF70990  38B000            bra.w   loc_FFF70A40  ; XREF OUT: 0xFFF70A40:loc_FFF70A40
loc_FFF70993:
  ; XREF IN: 0xFFF70988(Code_Near_Jump)
  FFF70993  FB62D32B0100      mov.l   #byte_12BD3, r6  ; XREF OUT: 0x00012BD3:byte_12BD3
  FFF70999  FDC285            shll    #2, r8, r5
  FFF7099C  4B56              add     r5, r6
  FFF7099E  FB7A0001          mov.l   #100h, r7
loc_FFF709A2:
  ; XREF IN: 0xFFF709E3(Code_Near_Jump)
  FFF709A2  6614              mov.l   #1, r4
  FFF709A4  EF43              mov.l   r4, r3
  FFF709A6  6602              mov.l   #0, r2
  FFF709A8  754141            mov.l   #41h, r1 ; 'A'
  FFF709AB  0541FAFF          bsr.a   sub_FFF703EC  ; XREF OUT: 0xFFF703EC:sub_FFF703EC
  FFF709AF  6101              cmp     #0, r1
  FFF709B1  290C              blt.b   loc_FFF709BD  ; XREF OUT: 0xFFF709BD:loc_FFF709BD
  FFF709B3  EF61              mov.l   r6, r1
  FFF709B5  055C0700          bsr.a   sub_FFF71111  ; XREF OUT: 0xFFF71111:sub_FFF71111
  FFF709B9  6101              cmp     #0, r1
  FFF709BB  282A              bge.b   loc_FFF709E5  ; XREF OUT: 0xFFF709E5:loc_FFF709E5
loc_FFF709BD:
  ; XREF IN: 0xFFF709B1(Code_Near_Jump)
  FFF709BD  FB1A340C          mov.l   #0C34h, r1
  FFF709C1  05B1F9FF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
  FFF709C5  FB1A340C          mov.l   #0C34h, r1
  FFF709C9  05A9F9FF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
  FFF709CD  FB1A340C          mov.l   #0C34h, r1
  FFF709D1  6017              sub     #1, r7
  FFF709D3  059FF9FF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
  FFF709D7  FB1A340C          mov.l   #0C34h, r1
  FFF709DB  5F77              movu.w  r7, r7
  FFF709DD  0595F9FF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
  FFF709E1  6107              cmp     #0, r7
  FFF709E3  2ABF              bgt.b   loc_FFF709A2  ; XREF OUT: 0xFFF709A2:loc_FFF709A2
loc_FFF709E5:
  ; XREF IN: 0xFFF709BB(Code_Near_Jump)
  FFF709E5  6107              cmp     #0, r7
  FFF709E7  2072              beq.b   loc_FFF70A59  ; XREF OUT: 0xFFF70A59:loc_FFF70A59
  FFF709E9  FB5E408208        mov.l   #SCI0_BASE, r5  ; XREF OUT: 0x00088240:SCI0_BASE
  FFF709EE  6631              mov.l   #3, r1
  FFF709F0  3C5100            mov.b   #0, 1[r5]
  FFF709F3  057FF9FF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
  FFF709F7  FDC487            shll    #4, r8, r7
  FFF709FA  FB12C32B0100      mov.l   #byte_12BC3, r1  ; XREF OUT: 0x00012BC3:byte_12BC3
  FFF70A00  4B71              add     r7, r1
  FFF70A02  05640600          bsr.a   sub_FFF71066  ; XREF OUT: 0xFFF71066:sub_FFF71066
  FFF70A06  711600            add     #0, r1, r6
  FFF70A09  280A              bge.b   loc_FFF70A13  ; XREF OUT: 0xFFF70A13:loc_FFF70A13
  FFF70A0B  FB1200A480C0      mov.l   #-3F7F5C00h, r1
  FFF70A11  2E2F              bra.b   loc_FFF70A40  ; XREF OUT: 0xFFF70A40:loc_FFF70A40
loc_FFF70A13:
  ; XREF IN: 0xFFF70A09(Code_Near_Jump)
  FFF70A13  FB12B32B0100      mov.l   #byte_12BB3, r1  ; XREF OUT: 0x00012BB3:byte_12BB3
  FFF70A19  4B71              add     r7, r1
  FFF70A1B  EF17              mov.l   r1, r7
  FFF70A1D  059E0500          bsr.a   sub_FFF70FBB  ; XREF OUT: 0xFFF70FBB:sub_FFF70FBB
  FFF70A21  711600            add     #0, r1, r6
  FFF70A24  280A              bge.b   loc_FFF70A2E  ; XREF OUT: 0xFFF70A2E:loc_FFF70A2E
  FFF70A26  FB1200B180C0      mov.l   #-3F7F4F00h, r1
  FFF70A2C  2E14              bra.b   loc_FFF70A40  ; XREF OUT: 0xFFF70A40:loc_FFF70A40
loc_FFF70A2E:
  ; XREF IN: 0xFFF70A24(Code_Near_Jump)
  FFF70A2E  EF81              mov.l   r8, r1
  FFF70A30  EF72              mov.l   r7, r2
  FFF70A32  393700            bsr.w   sub_FFF70A69  ; XREF OUT: 0xFFF70A69:sub_FFF70A69
  FFF70A35  711600            add     #0, r1, r6
  FFF70A38  2811              bge.b   loc_FFF70A49  ; XREF OUT: 0xFFF70A49:loc_FFF70A49
  FFF70A3A  FB1200B880C0      mov.l   #-3F7F4800h, r1
loc_FFF70A40:
  ; XREF IN: 0xFFF70990(Code_Near_Jump), 0xFFF70A11(Code_Near_Jump), 0xFFF70A2C(Code_Near_Jump)
  FFF70A40  0505F8FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF70A44  EF61              mov.l   r6, r1
  FFF70A46  3F6803            rtsd    #0Ch, r6-r8
loc_FFF70A49:
  ; XREF IN: 0xFFF70A38(Code_Near_Jump)
  FFF70A49  FB52B12B0100      mov.l   #byte_12BB1, r5  ; XREF OUT: 0x00012BB1:byte_12BB1
  FFF70A4F  6614              mov.l   #1, r4
  FFF70A51  FE0854            mov.b   r4, [r8, r5]
  FFF70A54  6601              mov.l   #0, r1
  FFF70A56  3F6803            rtsd    #0Ch, r6-r8
loc_FFF70A59:
  ; XREF IN: 0xFFF709E7(Code_Near_Jump)
  FFF70A59  FB12009480C0      mov.l   #-3F7F6C00h, r1
  FFF70A5F  05E6F7FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF70A63  FB16F9            mov.l   #-7, r1
  FFF70A66  3F6803            rtsd    #0Ch, r6-r8
